//! Expression node types: literals, operators, and
//! the expression tree.

const std = @import("std");
const span_mod = @import("span");
const interner_mod = @import("interner");
const mem = @import("mem");
const SmallVector = mem.SmallVector;
const ast = @import("ast.zig");
const Span = ast.Span;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;
const CollationName = ast.CollationName;
const InternedId = ast.InternedId;

const Query = ast.Query;
const TypeName = ast.TypeName;
const SelectItem = ast.SelectItem;
const TableExpr = ast.TableExpr;

/// A literal value.
pub const Literal = union(enum) {
    null,
    true_,
    false_,
    /// Raw numeric text as written (for example "1.5e3" or "0x1F").
    number: []const u8,
    /// Decoded string bytes.
    string: []const u8,
    /// Decoded blob bytes.
    blob: []const u8,
    /// Bit string digits ("0" and "1" characters).
    bit_string: []const u8,
    current_date,
    /// Optional fractional-seconds precision.
    current_time: ?u32,
    /// Optional fractional-seconds precision.
    current_timestamp: ?u32,
    current_user,
    session_user,
    /// Bare USER (PostgreSQL).
    user,
    /// Bare CURRENT_SCHEMA (PostgreSQL).
    current_schema,
};

/// A parameter placeholder.
pub const Parameter = union(enum) {
    /// Bare `?`.
    anonymous,
    /// `?NNN`.
    indexed: u32,
    /// `$n`.
    dollar: u32,
    /// `:name` or `@name`.
    named: Named,

    pub const Named = struct {
        sigil: u8, // ':', '@', or '$'
        name: InternedId,
    };
};

/// Binary operators. `custom` carries the raw operator text for
/// operators outside the built-in set.
pub const BinaryOp = union(enum) {
    add,
    sub,
    mul,
    div,
    mod,
    concat,
    eq,
    ne,
    lt,
    le,
    gt,
    ge,
    and_,
    or_,
    bit_and,
    bit_or,
    shift_left,
    shift_right,
    pow,
    json_arrow,
    json_arrow_text,
    json_path,
    json_path_text,
    contains,
    contained_by,
    key_exists,
    key_exists_any,
    key_exists_all,
    regex_match,
    regex_imatch,
    regex_not_match,
    regex_not_imatch,
    starts_with,
    at_at,
    /// Integer division (MySQL DIV).
    int_div,
    /// Bitwise XOR (MySQL ^).
    bit_xor,
    /// Logical XOR (MySQL XOR).
    xor,
    /// Null-safe equality (MySQL `<=>`).
    null_safe_eq,
    /// User-variable assignment (MySQL :=).
    assign,
    custom: []const u8,
    /// OPERATOR(schema.op) infix form
    /// (PostgreSQL), boxed like OrderItem's
    /// using_op.
    qualified: *ast.OperatorName,

    const Tag = std.meta.Tag(BinaryOp);

    /// Binding powers (higher binds tighter), indexed by tag.
    /// The parser's Pratt loop and the printer's parenthesization
    /// share this table so the two cannot drift apart.
    const binding_powers = blk: {
        var table: [@typeInfo(Tag).@"enum".field_names.len]u8 = undefined;
        for (@typeInfo(Tag).@"enum".field_names, 0..) |name, i| {
            table[i] = switch (@field(Tag, name)) {
                .or_ => bp.or_,
                .and_ => bp.and_,
                .eq, .ne => bp.comparison,
                .lt, .le, .gt, .ge => bp.relational,
                .contains,
                .contained_by,
                .json_path,
                .json_path_text,
                .key_exists,
                .key_exists_any,
                .key_exists_all,
                .regex_match,
                .regex_imatch,
                .regex_not_match,
                .regex_not_imatch,
                .starts_with,
                .at_at,
                .custom,
                .qualified,
                => bp.other_op,
                .bit_and, .bit_or, .shift_left, .shift_right => bp.bitwise,
                .add, .sub => bp.additive,
                .mul, .div, .mod, .int_div => bp.multiplicative,
                .pow, .bit_xor => bp.pow,
                .xor => bp.xor_,
                .null_safe_eq => bp.comparison,
                .assign => bp.assign,
                .concat, .json_arrow, .json_arrow_text => bp.concat,
            };
        }
        break :blk table;
    };

    const comparisons = blk: {
        var table: [@typeInfo(Tag).@"enum".field_names.len]bool = @splat(false);
        for ([_]Tag{ .eq, .ne, .lt, .le, .gt, .ge }) |tag| {
            table[@backingInt(tag)] = true;
        }
        break :blk table;
    };

    /// Pratt binding power of this operator.
    pub fn bindingPower(op: BinaryOp) u8 {
        return binding_powers[@backingInt(std.meta.activeTag(op))];
    }

    /// True for the six comparison operators (the ones that may
    /// take ANY/ALL/SOME quantifiers).
    pub fn isComparison(op: BinaryOp) bool {
        return comparisons[@backingInt(std.meta.activeTag(op))];
    }
};

/// Named binding powers shared by the parser's Pratt
/// loop and the printer's parenthesization. Every
/// precedence level the two machines use is named
/// here exactly once; dialect descriptors override
/// individual operator powers (`||`, `->`, unary
/// minus) on top of these levels.
pub const bp = struct {
    /// `OR`.
    pub const assign: u8 = 5;
    pub const or_: u8 = 10;
    /// XOR (MySQL): between OR and AND.
    pub const xor_: u8 = 15;
    /// `AND`; also the floor of a BETWEEN low operand.
    pub const and_: u8 = 20;
    /// `NOT` operand floor (between AND and comparison).
    pub const not_operand: u8 = 25;
    /// Equality and the keyword comparison forms
    /// (IS, BETWEEN, IN, LIKE family).
    pub const comparison: u8 = 30;
    /// Just above comparison: postfix COLLATE and
    /// `::`, and the operand floor for forms whose
    /// operands must bind tighter than a comparison
    /// (BETWEEN bounds, LIKE pattern and escape, IN
    /// and IS right operands).
    pub const above_comparison: u8 = 31;
    /// `<`, `<=`, `>`, `>=`.
    pub const relational: u8 = 40;
    /// PostgreSQL other operators and custom operators.
    pub const other_op: u8 = 45;
    /// `&`, `|`, `<<`, `>>`.
    pub const bitwise: u8 = 50;
    /// `+`, `-`.
    pub const additive: u8 = 60;
    /// `*`, `/`, `%`.
    pub const multiplicative: u8 = 70;
    /// `^`.
    pub const pow: u8 = 75;
    /// `||`, `->`, `->>` at the SQLite level.
    pub const concat: u8 = 80;
    /// `AT TIME ZONE` (PostgreSQL): above `^` and
    /// concatenation, below the unary operand floor.
    pub const at_time_zone: u8 = 82;
    /// Unary operand floor for prefix operators other
    /// than minus/plus (whose floor is dialect-resolved).
    pub const unary_operand: u8 = 85;
    /// Primary expressions: tighter than every operator.
    pub const primary: u8 = 100;
};

/// Prefix operators.
pub const UnaryOp = enum {
    neg,
    pos,
    not_,
    logical_not,
    bit_not,
    abs,
    sqrt,
    cbrt,
    /// OPERATOR(schema.op) prefix form
    /// (PostgreSQL); the name rides on Unary.
    qualified,
    /// A custom prefix operator run
    /// (PostgreSQL); the text rides on Unary.
    custom,
    /// BINARY expr cast (MySQL).
    binary_cast,
};

/// One expression node.
pub const Expr = struct {
    span: Span,
    kind: Kind,
    /// Internal height accounting, not grammar
    /// structure: the expression-tree depth of this
    /// node (a leaf is 1), computed by the parser at
    /// construction under the dialect descriptor's
    /// height mode. The parser rejects trees deeper
    /// than the dialect limit. That bound alone does
    /// not make recursion safe: a 1000-deep spine
    /// still overflows a 1 MiB stack under fat frames,
    /// so consumers walk spine forms iteratively (see
    /// walk.zig) rather than recursing per level.
    /// Consumers must not read meaning into the value
    /// beyond the parser's bound enforcement.
    depth: u32,
    /// Internal height accounting, not grammar
    /// structure: the effective height of this node
    /// under the dialect's expression-height
    /// accounting. Under SQLite's mode it is the
    /// largest accumulated height of any expression
    /// inside this subtree, where a subquery node
    /// adds its own height to the base its inner
    /// expressions are checked against, mirroring
    /// SQLITE_MAX_EXPR_DEPTH. The parser rejects
    /// nodes whose effective height exceeds the
    /// dialect limit. The field is exposed on this
    /// public struct, but it is parser bookkeeping,
    /// not grammar structure: consumers must not read
    /// meaning into the value beyond the parser's
    /// bound enforcement, and structural equality
    /// ignores it.
    wheight: u32 = 1,

    pub const Kind = union(enum) {
        /// A literal value.
        literal: Literal,
        /// A column reference.
        column: QualifiedName,
        /// A parameter placeholder.
        parameter: Parameter,
        /// Prefix operation.
        unary: Unary,
        /// Binary operation.
        binary: Binary,
        /// `IS [NOT] NULL`, `ISNULL`, `NOTNULL`.
        is_null: IsNull,
        /// `IS [NOT] TRUE / FALSE / UNKNOWN`.
        is_truth: IsTruth,
        /// `IS [NOT] DISTINCT FROM`.
        is_distinct_from: IsDistinctFrom,
        /// `BETWEEN`.
        between: Between,
        /// `IN`.
        in_: In,
        /// `LIKE` family: LIKE, GLOB, REGEXP, MATCH.
        like: Like,
        /// `CASE`.
        case_: Case,
        /// `CAST(expr AS type)`.
        cast: Cast,
        /// A function call. Boxed: FunctionCall is
        /// far larger than every other payload, so
        /// inline storage would size every Expr by it.
        function_call: *FunctionCall,
        /// Superset variant; never produced by the SQLite parser.
        extract: Extract,
        /// Superset variant; never produced by the SQLite parser.
        substring: Substring,
        /// Superset variant; never produced by the SQLite parser.
        trim: Trim,
        /// Superset variant; never produced by the SQLite parser.
        position: Position,
        /// Superset variant; never produced by the SQLite parser.
        overlay: Overlay,
        /// Scalar subquery.
        subquery: *Query,
        /// `EXISTS (query)`.
        exists: *Query,
        /// Row value `(a, b, ...)`.
        row: SmallVector(*Expr, 4),
        /// Superset variant; never produced by the SQLite parser.
        array: Array,
        /// Superset variant; never produced by the SQLite parser.
        subscript: Subscript,
        /// Superset variant; never produced by the SQLite parser.
        field: Field,
        /// `expr COLLATE name`.
        collate: Collate,
        /// Superset variant; never produced by the SQLite parser.
        typed_literal: TypedLiteral,
        /// Superset variant; never produced by the SQLite parser.
        quantified: Quantified,
        /// The DEFAULT keyword in VALUES rows and SET assignments.
        default,
        /// Superset variant; never produced by the SQLite parser.
        at_time_zone: AtTimeZone,
        /// Superset variant; never produced by the SQLite parser.
        overlaps: Overlaps,
        /// Superset variant; never produced by the SQLite parser.
        row_star: QualifiedName,
        /// (expr).* row expansion (PostgreSQL):
        /// the base composite value.
        expand: *Expr,
        /// SQL/JSON special forms (PostgreSQL).
        /// Boxed: the payload is far larger than
        /// every other variant.
        json: *JsonExpr,
        /// `IS [NOT] JSON` predicate (PostgreSQL).
        is_json: IsJson,
        /// INTERVAL expr unit (MySQL).
        interval: Interval,
        /// A user or system variable (MySQL
        /// @name, @@scope.name).
        variable: Variable,
        /// XML special forms (PostgreSQL). Boxed
        /// like `json`.
        xml: *XmlExpr,
        /// CONVERT(expr USING charset) (MySQL).
        convert_using: ConvertUsing,
        /// MATCH (columns) AGAINST (expr [mode])
        /// (MySQL full-text search).
        match_against: MatchAgainst,
        /// JSON_VALUE(expr, path [RETURNING type]
        /// [behavior ON EMPTY] [behavior ON ERROR])
        /// (MySQL).
        json_value: JsonValue,
    };

    /// Payload of `unary`.
    pub const Unary = struct {
        op: UnaryOp,
        expr: *Expr,
        /// The operator name for the qualified
        /// prefix form.
        qualified: ?*ast.OperatorName = null,
        /// The operator text for the custom
        /// prefix form.
        custom_text: []const u8 = "",
    };
    /// Payload of `binary`.
    pub const Binary = struct { op: BinaryOp, left: *Expr, right: *Expr };
    /// Payload of `is_null`; `negated` is true for `IS NOT NULL` and `NOTNULL`.
    pub const IsNull = struct { expr: *Expr, negated: bool };
    pub const Interval = struct { expr: *Expr, unit: Name };
    /// Payload of `convert_using`.
    pub const ConvertUsing = struct { expr: *Expr, charset: Name };
    /// Payload of `match_against`.
    pub const MatchAgainst = struct {
        columns: SmallVector(Name, 2),
        expr: *Expr,
        mode: enum { natural, boolean, query_expansion, natural_query_expansion } = .natural,
    };
    /// Payload of `json_value`.
    pub const JsonValue = struct {
        expr: *Expr,
        path: *Expr,
        returning: ?TypeName = null,
        on_empty: ?JsonExpr.Behavior = null,
        on_error: ?JsonExpr.Behavior = null,
    };
    pub const Variable = struct {
        /// True for @@ (system), false for @ (user).
        system: bool,
        name: QualifiedName,
    };
    pub const IsTruth = struct {
        /// The ordered expression.
        expr: *Expr,
        negated: bool,
        value: enum { true_, false_, unknown },
    };
    /// Payload of `is_distinct_from`.
    pub const IsDistinctFrom = struct { left: *Expr, right: *Expr, negated: bool };
    /// Payload of `between`.
    pub const Between = struct { expr: *Expr, negated: bool, symmetric: bool = false, low: *Expr, high: *Expr };
    /// Payload of `in_`.
    pub const In = struct { expr: *Expr, negated: bool, source: InSource };
    pub const InSource = union(enum) {
        list: SmallVector(*Expr, 4),
        query: *Query,
        table: QualifiedName,
        /// Boxed like `function_call`.
        table_function: *FunctionCall,
    };
    pub const Like = struct {
        /// The ordered expression.
        expr: *Expr,
        negated: bool,
        op: enum { like, ilike, glob, regexp, match, similar, sounds_like },
        pattern: *Expr,
        escape: ?*Expr,
    };
    pub const Case = struct {
        operand: ?*Expr,
        whens: SmallVector(When, 4),
        else_: ?*Expr,
    };
    /// One `WHEN ... THEN ...` arm of a `Case`.
    pub const When = struct { condition: *Expr, result: *Expr };
    /// Payload of `cast`.
    pub const Cast = struct { expr: *Expr, type_name: TypeName };
    /// Payload of `extract`.
    pub const Extract = struct { field: Name, source: *Expr };
    /// Payload of `substring`.
    pub const Substring = struct {
        string: *Expr,
        from: ?*Expr,
        for_: ?*Expr,
        /// The SIMILAR pattern form:
        /// substring(string SIMILAR pattern
        /// ESCAPE escape). The escape is
        /// required in PostgreSQL.
        similar: ?Similar = null,

        pub const Similar = struct { pattern: *Expr, escape: *Expr };
    };
    pub const Trim = struct {
        mode: enum { both, leading, trailing },
        chars: ?*Expr,
        source: *Expr,
    };
    /// Payload of `position`.
    pub const Position = struct { substring: *Expr, string: *Expr };
    pub const Overlay = struct {
        string: *Expr,
        placing: *Expr,
        from: *Expr,
        for_: ?*Expr,
    };
    pub const Array = union(enum) {
        elements: SmallVector(*Expr, 4),
        query: *Query,
    };
    pub const Subscript = struct {
        base: *Expr,
        index: ?*Expr,
        slice: ?Slice,
    };
    /// Array slice bounds of a `Subscript`.
    pub const Slice = struct { lower: ?*Expr, upper: ?*Expr };
    /// Payload of `field`.
    pub const Field = struct { base: *Expr, name: Name };
    /// Payload of `collate`.
    pub const Collate = struct { expr: *Expr, name: CollationName };
    /// Payload of `typed_literal`; `value` is the decoded string.
    pub const TypedLiteral = struct { type_name: TypeName, value: []const u8 };
    /// Payload of `at_time_zone`.
    pub const AtTimeZone = struct {
        expr: *Expr,
        /// The zone operand; null is the
        /// AT LOCAL form.
        zone: ?*Expr,
    };
    /// Payload of `overlaps`; each side is a
    /// two-element row value or `ROW(...)` call.
    pub const Overlaps = struct { left: *Expr, right: *Expr };
    /// `left op ANY|ALL|SOME (right)` quantified comparison.
    pub const Quantified = struct {
        op: BinaryOp,
        quantifier: enum { any, some, all },
        left: *Expr,
        right: *Expr,
    };
};

/// Payload of `is_json`: `IS [NOT] JSON
/// [VALUE|OBJECT|ARRAY|SCALAR]
/// [{WITH|WITHOUT} UNIQUE [KEYS]]`.
pub const IsJson = struct {
    expr: *Expr,
    negated: bool,
    kind: ?enum { value, object, array, scalar } = null,
    unique: ?JsonExpr.Unique = null,
};

/// An XML special form (PostgreSQL):
/// XMLELEMENT, XMLFOREST, XMLPI, XMLROOT,
/// XMLPARSE, XMLSERIALIZE, and XMLEXISTS.
/// XMLCONCAT and XMLAGG are ordinary function
/// and aggregate calls in the catalog.
pub const XmlExpr = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        element: Element,
        forest: []NamedOpt,
        pi: Pi,
        root: Root,
        parse: Parse,
        serialize: Serialize,
        exists: Exists,
    };

    /// A value with its AS name, as in
    /// XMLATTRIBUTES(value AS name).
    pub const Named = struct {
        value: *Expr,
        name: Name,
    };

    /// A value with an optional AS name, as in
    /// XMLFOREST(value [AS name]). An unnamed
    /// value must be a column reference.
    pub const NamedOpt = struct {
        value: *Expr,
        name: ?Name = null,
    };

    pub const Element = struct {
        name: Name,
        attributes: []NamedOpt = &.{},
        content: []*Expr = &.{},
    };

    pub const Pi = struct {
        name: Name,
        content: ?*Expr = null,
    };

    pub const Root = struct {
        xml: *Expr,
        version: Version,
        standalone: ?Standalone = null,

        pub const Standalone = enum { yes, no, no_value };

        pub const Version = union(enum) {
            expr: *Expr,
            no_value,
        };
    };

    pub const Parse = struct {
        document: bool,
        expr: *Expr,
    };

    pub const Serialize = struct {
        document: bool,
        expr: *Expr,
        type_name: TypeName,
    };

    pub const Exists = struct {
        path: *Expr,
        passing: Passing,
    };

    /// A PASSING clause operand. The operand is
    /// a primary expression in PostgreSQL: a
    /// cast or operator form needs parentheses.
    pub const Passing = struct {
        by: By = .none,
        expr: *Expr,

        pub const By = enum { none, value, ref };
    };

    /// One XMLNAMESPACES entry.
    pub const Namespace = struct {
        uri: ?*Expr = null,
        alias: ?Name = null,
        /// True for the DEFAULT entry, which
        /// PostgreSQL parses and then rejects
        /// as not supported.
        is_default: bool = false,
    };
};

/// A SQL/JSON special form (PostgreSQL):
/// JSON_OBJECT, JSON_ARRAY, JSON_OBJECTAGG, and
/// JSON_ARRAYAGG are PostgreSQL 15 forms;
/// JSON_EXISTS, JSON_VALUE, and JSON_QUERY are
/// PostgreSQL 17 forms carried in the same
/// grammar, as MERGE BY SOURCE is. The clause
/// types are shared across the forms: one
/// FORMAT, RETURNING, null-treatment,
/// uniqueness, PASSING, wrapper, quotes, and
/// ON EMPTY / ON ERROR behavior shape serves
/// every form that admits it.
pub const JsonExpr = struct {
    span: Span,
    kind: Kind,

    pub const Kind = union(enum) {
        constructor: Constructor,
        serialize: Serialize,
        scalar: Scalar,
        object: Object,
        array: Array,
        object_agg: ObjectAgg,
        array_agg: ArrayAgg,
        exists: QueryFunc,
        value: QueryFunc,
        query: QueryFunc,
    };

    /// A FORMAT JSON clause; `encoding` is the
    /// ENCODING name as written (UTF8, UTF16,
    /// UTF32 in PostgreSQL; any other word is a
    /// semantic error there, so the grammar
    /// carries it verbatim).
    pub const Format = struct {
        encoding: ?[]const u8 = null,
    };

    /// A RETURNING clause: the result type and
    /// an optional FORMAT JSON clause.
    pub const Returning = struct {
        type_name: TypeName,
        format: ?Format = null,
    };

    /// NULL ON NULL or ABSENT ON NULL.
    pub const NullTreatment = enum { null_on_null, absent_on_null };

    /// WITH UNIQUE or WITHOUT UNIQUE, with the
    /// optional KEYS word recorded for printing.
    pub const Unique = struct {
        with: bool,
        keys_word: bool = false,
    };

    /// One JSON_OBJECT or JSON_OBJECTAGG pair.
    /// `value_form` records the `key VALUE value`
    /// spelling against `key : value`.
    pub const Pair = struct {
        key: *Expr,
        value: *Expr,
        value_form: bool = false,
        format: ?Format = null,
    };

    /// One JSON_ARRAY element or the JSON_ARRAYAGG
    /// value, with its FORMAT JSON clause.
    pub const Element = struct {
        expr: *Expr,
        format: ?Format = null,
    };

    /// JSON(expr [FORMAT JSON [ENCODING name]]
    /// [{WITH|WITHOUT} UNIQUE [KEYS]]): the
    /// PostgreSQL 19 constructor form.
    pub const Constructor = struct {
        expr: *Expr,
        format: ?Format = null,
        unique: ?Unique = null,
    };

    /// JSON_SERIALIZE(expr [FORMAT JSON
    /// [ENCODING name]] [RETURNING type [FORMAT
    /// JSON [ENCODING name]]]).
    pub const Serialize = struct {
        expr: *Expr,
        format: ?Format = null,
        returning: ?Returning = null,
    };

    /// JSON_SCALAR(expr): no clause tail.
    pub const Scalar = struct {
        expr: *Expr,
    };

    pub const Object = struct {
        pairs: []Pair = &.{},
        null_treatment: ?NullTreatment = null,
        unique: ?Unique = null,
        returning: ?Returning = null,
    };

    /// The query form carries `query` and no
    /// elements or null treatment.
    pub const Array = struct {
        elements: []Element = &.{},
        query: ?*Query = null,
        /// The FORMAT JSON clause after a query
        /// element: JSON_ARRAY(SELECT ... FORMAT
        /// JSON).
        query_format: ?Format = null,
        null_treatment: ?NullTreatment = null,
        returning: ?Returning = null,
    };

    pub const ObjectAgg = struct {
        pair: Pair,
        null_treatment: ?NullTreatment = null,
        unique: ?Unique = null,
        returning: ?Returning = null,
        filter: ?*Expr = null,
        over: ?Window = null,
    };

    pub const ArrayAgg = struct {
        element: Element,
        order_by: SmallVector(OrderItem, 2) = .{},
        null_treatment: ?NullTreatment = null,
        returning: ?Returning = null,
        filter: ?*Expr = null,
        over: ?Window = null,
    };

    /// One PASSING variable: `value [FORMAT
    /// JSON] AS name`.
    pub const Passing = struct {
        value: *Expr,
        format: ?Format = null,
        name: Name,
    };

    /// An ON EMPTY or ON ERROR behavior. The
    /// admitted set depends on the form:
    /// JSON_EXISTS takes TRUE, FALSE, UNKNOWN,
    /// and ERROR; JSON_VALUE takes ERROR, NULL,
    /// and DEFAULT; JSON_QUERY and JSON_TABLE
    /// columns also take EMPTY ARRAY and EMPTY
    /// OBJECT; JSON_TABLE takes ERROR and EMPTY.
    pub const Behavior = union(enum) {
        error_,
        null_,
        true_,
        false_,
        unknown,
        empty,
        empty_array,
        empty_object,
        default: *Expr,
    };

    /// A JSON_QUERY wrapper behavior.
    pub const Wrapper = enum {
        without,
        without_array,
        with_conditional,
        with_conditional_array,
        with_unconditional,
        with_unconditional_array,
    };

    /// A JSON_QUERY quotes behavior: KEEP or
    /// OMIT QUOTES, with the optional ON SCALAR
    /// STRING suffix.
    pub const Quotes = struct {
        omit: bool,
        on_scalar_string: bool = false,
    };

    /// JSON_EXISTS, JSON_VALUE, and JSON_QUERY:
    /// a context item, a path expression, and
    /// the shared clause tail. Wrapper and
    /// quotes belong to JSON_QUERY alone; the
    /// parser never sets them on the others.
    pub const QueryFunc = struct {
        context: *Expr,
        context_format: ?Format = null,
        path: *Expr,
        passing: []Passing = &.{},
        returning: ?Returning = null,
        wrapper: ?Wrapper = null,
        quotes: ?Quotes = null,
        on_empty: ?Behavior = null,
        on_error: ?Behavior = null,
    };
};

/// A function call.
pub const FunctionCall = struct {
    span: Span,
    /// Function name.
    name: QualifiedName,
    /// Arguments.
    args: SmallVector(Arg, 4),
    /// True for the `count(*)` form.
    star: bool = false,
    /// True for the DISTINCT argument mode.
    distinct: bool = false,
    /// Aggregate ORDER BY items.
    order_by: SmallVector(OrderItem, 2) = .{},
    /// FILTER (WHERE ...) predicate, if present.
    filter: ?*Expr = null,
    /// Window specification, if present.
    over: ?Window = null,
    /// WITHIN GROUP ordering; superset, always null in SQLite mode.
    within_group: ?SmallVector(OrderItem, 2) = null,
    /// GROUP_CONCAT separator string (MySQL).
    separator: ?[]const u8 = null,

    pub const Arg = union(enum) {
        /// The ordered expression.
        expr: *Expr,
        named: Named,
        /// VARIADIC expr (PostgreSQL): the array
        /// argument of a variadic call, always
        /// the last argument.
        variadic: *Expr,

        pub const Named = struct {
            name: Name,
            value: *Expr,
            /// True for `=>`, false for `:=`.
            fat_arrow: bool,
        };
    };
};

/// A window specification for OVER.
pub const Window = struct {
    span: Span,
    name: ?Name,
    /// PARTITION BY expressions.
    partition_by: SmallVector(*Expr, 2) = .{},
    /// Aggregate ORDER BY items.
    order_by: SmallVector(OrderItem, 2) = .{},
    /// Frame specification, if present.
    frame: ?Frame = null,

    pub const Frame = struct {
        unit: enum { rows, range, groups },
        start: Bound,
        end: ?Bound,
        exclude: ?enum { current_row, group, ties, no_others },
    };

    pub const Bound = union(enum) {
        unbounded_preceding,
        unbounded_following,
        current_row,
        preceding: *Expr,
        following: *Expr,
    };
};

/// A named window definition in a WINDOW clause.
pub const WindowDef = struct {
    span: Span,
    name: Name,
    window: Window,
};

/// One ORDER BY item.
pub const OrderItem = struct {
    span: Span,
    /// The ordered expression.
    expr: *Expr,
    /// Sort direction; null when unwritten.
    order: ?enum { asc, desc } = null,
    /// NULLS ordering; null when unwritten.
    nulls: ?enum { first, last } = null,
    /// `USING operator` ordering operator
    /// (PostgreSQL); boxed so OrderItem stays
    /// small. Null when unwritten.
    using_op: ?*ast.OperatorName = null,
};

/// A LIMIT/OFFSET pair. A null count means ALL (or OFFSET only).
pub const Limit = struct {
    span: Span,
    /// Row count; null means ALL or offset-only. The SQLite parser never produces null.
    count: ?*Expr,
    /// Offset expression, if present.
    offset: ?*Expr,
    /// FETCH ... WITH TIES (PostgreSQL).
    with_ties: bool = false,
};
