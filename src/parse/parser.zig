//! Recursive-descent SQL parser with Pratt expression parsing.
//!
//! The parser is total: hostile input yields a positioned
//! diagnostic, never a panic or an unbounded loop. Recursion depth
//! is capped; exceeding the cap is a clean error.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const dialect_mod = @import("dialect");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Token = lexer.Token;
const Keyword = lexer.Keyword;
const Diagnostic = errors.Diagnostic;
const expr_mod = @import("expr.zig");
const special_mod = @import("special.zig");
const names_mod = @import("names.zig");
const literals_mod = @import("literals.zig");
const tables_mod = @import("tables.zig");
const lists_mod = @import("lists.zig");
const query_mod = @import("query.zig");
const machine_mod = @import("machine.zig");
const dml_mod = @import("dml.zig");
const ddl_mod = @import("ddl.zig");
const constraints_mod = @import("constraints.zig");
const types_mod = @import("types.zig");
const stmt_mod = @import("stmt.zig");
const objects_mod = @import("objects.zig");
const admin_mod = @import("admin.zig");
const utility_mod = @import("utility.zig");
const replication_mod = @import("replication.zig");
const foreign_mod = @import("foreign.zig");
const catalog_mod = @import("catalog.zig");
const mysql_utility_mod = @import("mysql_utility.zig");
const mysql_alter_mod = @import("mysql_alter.zig");
const mysql_routine_mod = @import("mysql_routine.zig");

/// Errors returned by the parser. `ParseError` is a
/// syntax failure: the positioned diagnostic is
/// available from the parse entry points that report
/// one. `OutOfMemory` is an allocation failure from
/// the parse arena. Hostile input yields
/// `ParseError`, never a panic.
pub const Error = error{ ParseError, OutOfMemory };

/// Nesting carries no parser budget: query and
/// expression parsing run on the frame machine
/// (machine.zig), whose frames spill from an inline
/// buffer to the parse arena, so nesting is bounded
/// by SQLite's documented limits (expression height
/// 1000, compound arms 500) rather than the thread
/// stack.
const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// Speculative-parse save state: the token position,
/// the pending diagnostic, and every parser side-flag
/// a speculative parse can disturb. One struct serves
/// every speculation site, so a new side-flag joins
/// the save/restore contract by being added here.
pub const SaveState = struct {
    pos: usize,
    diag: ?Diagnostic,
    allow_default: bool,
    paren_query_ok: bool,
    primary_was_paren: bool,
    in_trigger_body: bool,
    last_generated_explicit: bool,
    prev_generated_implicit: bool,
    mysql_interval_ok: bool,
};

fn saveStateFn(self: anytype) SaveState {
    return .{
        .pos = self.pos,
        .diag = self.diag,
        .allow_default = self.allow_default,
        .paren_query_ok = self.paren_query_ok,
        .primary_was_paren = self.primary_was_paren,
        .in_trigger_body = self.in_trigger_body,
        .last_generated_explicit = self.last_generated_explicit,
        .prev_generated_implicit = self.prev_generated_implicit,
        .mysql_interval_ok = self.mysql_interval_ok,
    };
}

fn restoreStateFn(self: anytype, state: SaveState) void {
    self.pos = state.pos;
    self.diag = state.diag;
    self.allow_default = state.allow_default;
    self.paren_query_ok = state.paren_query_ok;
    self.primary_was_paren = state.primary_was_paren;
    self.in_trigger_body = state.in_trigger_body;
    self.last_generated_explicit = state.last_generated_explicit;
    self.prev_generated_implicit = state.prev_generated_implicit;
    self.mysql_interval_ok = state.mysql_interval_ok;
}

/// The parser, generic over the interner
/// implementation and the dialect descriptor: the
/// runtime parser uses the allocator-backed
/// `Interner`, while comptime evaluation uses a
/// comptime interner. The grammar logic is shared;
/// the descriptor (see the dialect module) selects
/// operator tables, binding powers, fragment gates,
/// and clause hooks at comptime, so a disabled
/// fragment costs nothing at runtime. SQLite is the
/// base dialect: core grammar code is SQLite-shaped,
/// and other dialects plug in through the
/// descriptor's hooks. Most callers use the root
/// entry points (`parse`, `parseWithDiagnostic`)
/// rather than instantiating this type directly.
pub fn ParserType(comptime InternerT: type, comptime desc: dialect_mod.Desc) type {
    return struct {
        /// The dialect descriptor this parser runs.
        pub const dialect_desc = desc;
        /// The dialect hooks type.
        pub const Hooks = desc.Hooks;

        /// Binding power of an operator in this dialect.
        pub fn bindingPower(self: *const @This(), op: ast.BinaryOp) u8 {
            _ = self;
            return desc.bindingPower(op);
        }

        /// The hook context handed to dialect hooks.
        pub fn hookCtx(self: *@This()) dialect_mod.HookCtx(@This()) {
            return .{ .p = self };
        }
        source: []const u8,
        tokens: []const Token,
        lex_diag: ?Diagnostic,
        arena: std.mem.Allocator,
        interner: *InternerT,
        pos: usize = 0,
        /// The frame machine stack (machine.zig):
        /// inline frames cover ordinary nesting with no
        /// allocation; spills grow through the arena.
        frames: machine_mod.FrameStack = .{},
        /// Machine result registers: a completed frame
        /// leaves its value here for its parent frame.
        res_query: ?*Query = null,
        res_body: ?*QueryBody = null,
        res_core: ?ast.SelectCore = null,
        res_table: ?ast.TableExpr = null,
        res_json_columns: ?[]ast.JsonTable.Column = null,
        res_table_list: SmallVector(ast.TableExpr, 2) = .{},
        res_with: ?ast.With = null,
        res_cte: ?ast.Cte = null,
        res_expr: ?*Expr = null,
        res_call: ?ast.FunctionCall = null,
        res_arg: ?ast.FunctionCall.Arg = null,
        res_in_source: ?Expr.InSource = null,
        res_select_item: ?ast.SelectItem = null,
        res_group_item: ?ast.GroupItem = null,
        res_window_def: ?ast.WindowDef = null,
        res_window: ?ast.Window = null,
        res_order_list: SmallVector(ast.OrderItem, 2) = .{},
        res_limit: ?ast.Limit = null,
        res_values_rows: []SmallVector(*Expr, 4) = &.{},
        diag: ?Diagnostic = null,
        allow_default: bool = false,
        /// A parenthesized query body is permitted in
        /// this position (SQLite admits it only inside
        /// expression and table parentheses, not as a
        /// compound arm or a bare statement body).
        paren_query_ok: bool = false,
        /// The primary just parsed was parenthesized;
        /// postfix field access rejects it in SQLite
        /// mode ((a).b is a syntax error there).
        primary_was_paren: bool = false,
        in_trigger_body: bool = false,
        /// Set by parseGenerated: the generated form
        /// carried an explicit STORED, VIRTUAL, or
        /// IDENTITY keyword.
        last_generated_explicit: bool = false,
        /// The previous column constraint was a generated
        /// form without an explicit STORED or VIRTUAL.
        prev_generated_implicit: bool = false,
        /// MySQL INTERVAL is not a standalone
        /// primary: it stands only as the right
        /// operand of + or -, or as the second
        /// argument of DATE_ADD and its kin. The
        /// sites that admit it set this flag for
        /// the immediately following primary.
        mysql_interval_ok: bool = false,

        pub const saveState = saveStateFn;
        pub const restoreState = restoreStateFn;

        // -- statement-family methods (defined in sibling modules) ------------
        pub const makeExpr = expr_mod.makeExpr;
        pub const callArgW = expr_mod.callArgW;
        pub const max_expr_depth = dialect_desc.max_expr_depth;
        pub const parseExpr = expr_mod.parseExpr;
        pub const startsQuantifiedComparison = expr_mod.startsQuantifiedComparison;
        pub const tokenBinaryOp = expr_mod.tokenBinaryOp;
        pub const parseExprBp = expr_mod.parseExprBp;
        pub const parseIs = expr_mod.parseIs;
        pub const parseInSource = expr_mod.parseInSource;
        pub const parseUnary = expr_mod.parseUnary;
        pub const parsePostfix = expr_mod.parsePostfix;
        pub const parsePrimary = expr_mod.parsePrimary;
        pub const parseNameRest = expr_mod.parseNameRest;
        pub const parseWordPrimary = expr_mod.parseWordPrimary;
        pub const looksLikeFunctionCall = special_mod.looksLikeFunctionCall;
        pub const tryParseTypedLiteral = special_mod.tryParseTypedLiteral;
        pub const parseCase = special_mod.parseCase;
        pub const parseCast = special_mod.parseCast;
        pub const parseRaise = special_mod.parseRaise;
        pub const parseExtract = special_mod.parseExtract;
        pub const parseSubstring = special_mod.parseSubstring;
        pub const parseTrim = special_mod.parseTrim;
        pub const parsePosition = special_mod.parsePosition;
        pub const parseOverlay = special_mod.parseOverlay;
        pub const parseFunctionCallRest = expr_mod.parseFunctionCallRest;
        pub const parseFunctionArg = expr_mod.parseFunctionArg;
        pub const parseExprAsArg = expr_mod.parseExprAsArg;
        pub const parseCallSuffixes = expr_mod.parseCallSuffixes;
        pub const parseWindow = query_mod.parseWindow;
        pub const frameBoundRank = query_mod.frameBoundRank;
        pub const atQueryStart = query_mod.atQueryStart;
        pub const atSubqueryStart = query_mod.atSubqueryStart;
        pub const parseOrderBy = query_mod.parseOrderBy;
        pub const parseOrderItem = query_mod.parseOrderItem;
        pub const parseOrderTail = query_mod.parseOrderTail;
        pub const parseLockingClauses = query_mod.parseLockingClauses;
        pub const parseMysqlSelectInto = query_mod.parseMysqlSelectInto;
        pub const parseSearchClause = query_mod.parseSearchClause;
        pub const parseCycleClause = query_mod.parseCycleClause;
        pub const parseTableSample = query_mod.parseTableSample;
        pub const parseWith = query_mod.parseWith;
        pub const parseNameList = query_mod.parseNameList;
        pub const parseNameListOrString = query_mod.parseNameListOrString;
        pub const parseCte = query_mod.parseCte;
        pub const parseQuery = query_mod.parseQuery;
        pub const parseQueryWith = query_mod.parseQueryWith;
        pub const finishQueryHeights = query_mod.finishQueryHeights;
        pub const finishBodyHeights = query_mod.finishBodyHeights;
        pub const bodyEndsInValues = query_mod.bodyEndsInValues;
        pub const parseLimitClause = query_mod.parseLimitClause;
        pub const setOpPrec = query_mod.setOpPrec;
        pub const parseQueryBodySet = query_mod.parseQueryBodySet;
        pub const parseQueryBodyPrimary = query_mod.parseQueryBodyPrimary;
        pub const parseValuesRows = query_mod.parseValuesRows;
        pub const parseValuesRow = query_mod.parseValuesRow;
        pub const parseSelectCore = query_mod.parseSelectCore;
        pub const parseGroupItem = query_mod.parseGroupItem;
        pub const parseWindowDef = query_mod.parseWindowDef;
        pub const parseSelectList = query_mod.parseSelectList;
        pub const parseSelectItem = query_mod.parseSelectItem;
        pub const parseOptionalAlias = query_mod.parseOptionalAlias;
        pub const parseTableExprList = tables_mod.parseTableExprList;
        pub const parseTableExpr = tables_mod.parseTableExpr;
        pub const scanJoinOp = tables_mod.scanJoinOp;
        pub const parseTablePrimary = tables_mod.parseTablePrimary;
        pub const parseOptionalTableAlias = tables_mod.parseOptionalTableAlias;
        pub const parseConflictAlgo = dml_mod.parseConflictAlgo;
        pub const parseReturning = dml_mod.parseReturning;
        pub const parseInsert = dml_mod.parseInsert;
        pub const parseOnConflict = dml_mod.parseOnConflict;
        pub const parseAssignments = dml_mod.parseAssignments;
        pub const parseAssignment = dml_mod.parseAssignment;
        pub const peekQueryStart = dml_mod.peekQueryStart;
        pub const parseTableRef = dml_mod.parseTableRef;
        pub const parseIndexedSuffix = dml_mod.parseIndexedSuffix;
        pub const atOnConflict = dml_mod.atOnConflict;
        pub const startsParenthesizedQuery = dml_mod.startsParenthesizedQuery;
        pub const startsAssignmentQuery = dml_mod.startsAssignmentQuery;
        pub const parseUpdate = dml_mod.parseUpdate;
        pub const parseDelete = dml_mod.parseDelete;
        pub const parseMerge = dml_mod.parseMerge;
        pub const parseMergeAction = dml_mod.parseMergeAction;
        pub const parseOverriding = dml_mod.parseOverriding;
        pub const parseIndexedColumn = constraints_mod.parseIndexedColumn;
        pub const atGeneratedClause = types_mod.atGeneratedClause;
        pub const atOpclassStart = constraints_mod.atOpclassStart;
        pub const parseIndexedColumnList = constraints_mod.parseIndexedColumnList;
        pub const parseFkAction = constraints_mod.parseFkAction;
        pub const parseNoInheritOpt = constraints_mod.parseNoInheritOpt;
        pub const parseEnforcedOpt = constraints_mod.parseEnforcedOpt;
        pub const parseColumnIndexTail = constraints_mod.parseColumnIndexTail;
        pub const parseForeignKeyRest = constraints_mod.parseForeignKeyRest;
        pub const parseColumnConstraint = constraints_mod.parseColumnConstraint;
        pub const parseDeferrableInitially = constraints_mod.parseDeferrableInitially;
        pub const parseDefaultExpr = constraints_mod.parseDefaultExpr;
        pub const parseGenerated = constraints_mod.parseGenerated;
        pub const parseSequenceOptions = constraints_mod.parseSequenceOptions;
        pub const parseSequenceOption = constraints_mod.parseSequenceOption;
        pub const atSequenceOption = constraints_mod.atSequenceOption;
        pub const parseSignedInt = constraints_mod.parseSignedInt;
        pub const parseColumnDef = constraints_mod.parseColumnDef;
        pub const atTableConstraintStart = constraints_mod.atTableConstraintStart;
        pub const parseTableConstraint = constraints_mod.parseTableConstraint;
        pub const parseMysqlTableOptions = constraints_mod.parseMysqlTableOptions;
        pub const parseMysqlTableOptionsNoComma = constraints_mod.parseMysqlTableOptionsNoComma;
        pub const parseMysqlAlterAction = mysql_alter_mod.parseMysqlAlterAction;
        pub const parseMysqlIndexOptions = constraints_mod.parseMysqlIndexOptions;
        pub const parseMysqlIndexDef = constraints_mod.parseMysqlIndexDef;
        pub const parseMysqlPartitionOptions = constraints_mod.parseMysqlPartitionOptions;
        pub const parseNullsDistinct = constraints_mod.parseNullsDistinct;
        pub const parseConstraintIndexTail = constraints_mod.parseConstraintIndexTail;
        pub const parseConstraintAttributes = constraints_mod.parseConstraintAttributes;
        pub const parseExcludeElement = constraints_mod.parseExcludeElement;
        pub const parseCreateTable = ddl_mod.parseCreateTable;
        pub const parseLikeSource = ddl_mod.parseLikeSource;
        pub const tryParseAsColumns = ddl_mod.tryParseAsColumns;
        pub const parseTableOptions = ddl_mod.parseTableOptions;
        pub const parsePgTableTail = ddl_mod.parsePgTableTail;
        pub const parseCreateTableAsSource = ddl_mod.parseCreateTableAsSource;
        pub const parseWithDataOpt = ddl_mod.parseWithDataOpt;
        pub const parseStorageParam = ddl_mod.parseStorageParam;
        pub const parsePartitionSpec = ddl_mod.parsePartitionSpec;
        pub const parsePartitionKey = ddl_mod.parsePartitionKey;
        pub const atPartitionOpclassStart = ddl_mod.atPartitionOpclassStart;
        pub const parsePartitionOf = ddl_mod.parsePartitionOf;
        pub const parsePartitionColumn = ddl_mod.parsePartitionColumn;
        pub const parsePartitionBound = ddl_mod.parsePartitionBound;
        pub const parsePartitionBoundItem = ddl_mod.parsePartitionBoundItem;
        pub const parseCreateIndex = ddl_mod.parseCreateIndex;
        pub const parseCreateView = ddl_mod.parseCreateView;
        pub const parseOfType = ddl_mod.parseOfType;
        pub const parseCreateVirtualTable = ddl_mod.parseCreateVirtualTable;
        pub const parseVirtualTableArgs = ddl_mod.parseVirtualTableArgs;
        pub const parseCreateTrigger = ddl_mod.parseCreateTrigger;
        pub const parseCreate = ddl_mod.parseCreate;
        pub const parseDrop = ddl_mod.parseDrop;
        pub const parseAlter = ddl_mod.parseAlter;
        pub const parseAlterTable = ddl_mod.parseAlterTable;
        pub const parseAlterForeignTable = ddl_mod.parseAlterForeignTable;
        pub const parseAlterIndex = ddl_mod.parseAlterIndex;
        pub const parseRoleName = ddl_mod.parseRoleName;
        pub const parseAlterEnable = ddl_mod.parseAlterEnable;
        pub const parseAlterObject = objects_mod.parseAlterObject;
        pub const decodeAnyString = objects_mod.decodeAnyString;
        pub const atStringLiteral = objects_mod.atStringLiteral;
        pub const parseAlterAction = ddl_mod.parseAlterAction;
        pub const parseAttachDetach = ddl_mod.parseAttachDetach;
        pub const parseAlterConstraint = ddl_mod.parseAlterConstraint;
        pub const parseTypeParam = types_mod.parseTypeParam;
        pub const parseTypeName = types_mod.parseTypeName;
        pub const parseBegin = stmt_mod.parseBegin;
        pub const parseTransactionName = stmt_mod.parseTransactionName;
        pub const parseCommit = stmt_mod.parseCommit;
        pub const parseAndChain = stmt_mod.parseAndChain;
        pub const parseRollback = stmt_mod.parseRollback;
        pub const parseExplain = stmt_mod.parseExplain;
        pub const unescapeQuoted = names_mod.unescapeQuoted;
        pub const parseBracketName = names_mod.parseBracketName;
        pub const atNameStart = names_mod.atNameStart;
        pub const parseName = names_mod.parseName;
        pub const parseNameLoose = names_mod.parseNameLoose;
        pub const parseNameClass = names_mod.parseNameClass;
        pub const parseColId = names_mod.parseColId;
        pub const parseNonReservedName = names_mod.parseNonReservedName;
        pub const parseNameOrString = names_mod.parseNameOrString;
        pub const peekNameStart = names_mod.peekNameStart;
        pub const atLooseNameStart = names_mod.atLooseNameStart;
        pub const parseQualifiedName = names_mod.parseQualifiedName;
        pub const parseQualifiedNameLoose = names_mod.parseQualifiedNameLoose;
        pub const parseQualifiedNameOrString = names_mod.parseQualifiedNameOrString;
        pub const parseQualifiedNameKind = names_mod.parseQualifiedNameKind;
        pub const parseFuncName = names_mod.parseFuncName;
        pub const parseAnyName = names_mod.parseAnyName;
        pub const parsePgQualifiedName = names_mod.parsePgQualifiedName;
        pub const parseTypeQualifiedName = names_mod.parseTypeQualifiedName;
        pub const eatIfNotExists = names_mod.eatIfNotExists;
        pub const eatIfExists = names_mod.eatIfExists;
        pub const decodeString = literals_mod.decodeString;
        pub const decodeEString = literals_mod.decodeEString;
        pub const decodeDollarString = literals_mod.decodeDollarString;
        pub const decodeUString = literals_mod.decodeUString;
        pub const decodeUIdent = literals_mod.decodeUIdent;
        pub const decodeStringConcat = literals_mod.decodeStringConcat;
        pub const decodeBlob = literals_mod.decodeBlob;
        pub const parsePragma = stmt_mod.parsePragma;
        pub const parseExplainOption = stmt_mod.parseExplainOption;
        pub const parsePragmaValue = stmt_mod.parsePragmaValue;
        pub const parseVacuum = stmt_mod.parseVacuum;
        pub const parseAttach = stmt_mod.parseAttach;
        pub const parsePgTypeName = objects_mod.parsePgTypeName;
        pub const parseFunctionTypeName = objects_mod.parseFunctionTypeName;
        pub const parseBoolValue = objects_mod.parseBoolValue;
        pub const parseFunctionDefArg = objects_mod.parseFunctionDefArg;
        pub const parseSignatureArg = objects_mod.parseSignatureArg;
        pub const parseReturnsTableColumn = objects_mod.parseReturnsTableColumn;
        pub const parseCreateFunction = objects_mod.parseCreateFunction;
        pub const parseCreateType = objects_mod.parseCreateType;
        pub const parseCompositeAttr = objects_mod.parseCompositeAttr;
        pub const parseCreateDomain = objects_mod.parseCreateDomain;
        pub const parseOperatorName = objects_mod.parseOperatorName;
        pub const parseCreateSchema = objects_mod.parseCreateSchema;
        pub const parseCreateSequence = objects_mod.parseCreateSequence;
        pub const parseCreateExtension = objects_mod.parseCreateExtension;
        pub const parseCreateOperatorClassOrFamily = objects_mod.parseCreateOperatorClassOrFamily;
        pub const parseOperatorClassElement = objects_mod.parseOperatorClassElement;
        pub const parseFunctionSignature = objects_mod.parseFunctionSignature;
        pub const parseAggregateSignature = objects_mod.parseAggregateSignature;
        pub const parseOperatorSignature = objects_mod.parseOperatorSignature;
        pub const parseCreateRule = objects_mod.parseCreateRule;
        pub const parseAlterRule = objects_mod.parseAlterRule;
        pub const parseCreatePolicy = objects_mod.parseCreatePolicy;
        pub const parseAlterPolicy = objects_mod.parseAlterPolicy;
        pub const parseCreateRole = objects_mod.parseCreateRole;
        pub const parseAlterRole = objects_mod.parseAlterRole;
        pub const parseCreateMaterializedView = objects_mod.parseCreateMaterializedView;
        pub const parseAlterMaterializedView = objects_mod.parseAlterMaterializedView;
        pub const parseRefreshMaterializedView = objects_mod.parseRefreshMaterializedView;
        pub const parseCreateCast = objects_mod.parseCreateCast;
        pub const parseCreateOperator = objects_mod.parseCreateOperator;
        pub const parseAlterOperator = objects_mod.parseAlterOperator;
        pub const parseCreateAggregate = objects_mod.parseCreateAggregate;
        pub const parseAlterAggregate = objects_mod.parseAlterAggregate;
        pub const parseDropObject = objects_mod.parseDropObject;
        pub const parseSetClauseRest = objects_mod.parseSetClauseRest;
        pub const parseSetValue = objects_mod.parseSetValue;
        pub const parseSignedNumberText = objects_mod.parseSignedNumberText;
        pub const parseSet = admin_mod.parseSet;
        pub const parseTransactionModes = admin_mod.parseTransactionModes;
        pub const parseTimeZoneValue = admin_mod.parseTimeZoneValue;
        pub const parseShow = admin_mod.parseShow;
        pub const parseReset = admin_mod.parseReset;
        pub const parseTruncate = admin_mod.parseTruncate;
        pub const parsePrepare = admin_mod.parsePrepare;
        pub const parseExecute = admin_mod.parseExecute;
        pub const parseDeallocate = admin_mod.parseDeallocate;
        pub const parseGrant = admin_mod.parseGrant;
        pub const parseRevoke = admin_mod.parseRevoke;
        pub const parseGrantee = admin_mod.parseGrantee;
        pub const parseComment = admin_mod.parseComment;
        pub const boxUtility = utility_mod.boxUtility;
        pub const parseAbort = utility_mod.parseAbort;
        pub const parseStartTransaction = utility_mod.parseStartTransaction;
        pub const parsePreparedTransactionId = utility_mod.parsePreparedTransactionId;
        pub const parseCall = utility_mod.parseCall;
        pub const parseDo = utility_mod.parseDo;
        pub const parseDeclareCursor = utility_mod.parseDeclareCursor;
        pub const parseFetch = utility_mod.parseFetch;
        pub const parseCloseCursor = utility_mod.parseCloseCursor;
        pub const parseCopy = utility_mod.parseCopy;
        pub const parseOptionList = utility_mod.parseOptionList;
        pub const parseOptionListEq = utility_mod.parseOptionListEq;
        pub const parseCreatePublication = replication_mod.parseCreatePublication;
        pub const parseAlterPublication = replication_mod.parseAlterPublication;
        pub const parseCreateSubscription = replication_mod.parseCreateSubscription;
        pub const parseAlterSubscription = replication_mod.parseAlterSubscription;
        pub const parseForeignOptions = foreign_mod.parseForeignOptions;
        pub const parseCreateForeignDataWrapper = foreign_mod.parseCreateForeignDataWrapper;
        pub const parseAlterForeignDataWrapper = foreign_mod.parseAlterForeignDataWrapper;
        pub const parseCreateServer = foreign_mod.parseCreateServer;
        pub const parseAlterServer = foreign_mod.parseAlterServer;
        pub const parseUserMappingRole = foreign_mod.parseUserMappingRole;
        pub const parseCreateUserMapping = foreign_mod.parseCreateUserMapping;
        pub const parseAlterUserMapping = foreign_mod.parseAlterUserMapping;
        pub const parseDropUserMapping = foreign_mod.parseDropUserMapping;
        pub const parseCreateForeignTable = foreign_mod.parseCreateForeignTable;
        pub const parseCreateAccessMethod = catalog_mod.parseCreateAccessMethod;
        pub const parseCreateLanguage = catalog_mod.parseCreateLanguage;
        pub const parseAlterLanguage = catalog_mod.parseAlterLanguage;
        pub const parseCreateTablespace = catalog_mod.parseCreateTablespace;
        pub const parseAlterTablespace = catalog_mod.parseAlterTablespace;
        pub const parseCreateCollation = catalog_mod.parseCreateCollation;
        pub const parseAlterCollation = catalog_mod.parseAlterCollation;
        pub const parseCreateConversion = catalog_mod.parseCreateConversion;
        pub const parseAlterConversion = catalog_mod.parseAlterConversion;
        pub const parseCreateDatabase = catalog_mod.parseCreateDatabase;
        pub const parseAlterDatabase = catalog_mod.parseAlterDatabase;
        pub const parseAlterSystem = catalog_mod.parseAlterSystem;
        pub const parseCreateEventTrigger = catalog_mod.parseCreateEventTrigger;
        pub const parseAlterEventTrigger = catalog_mod.parseAlterEventTrigger;
        pub const parseCreateStatistics = catalog_mod.parseCreateStatistics;
        pub const parseAlterStatistics = catalog_mod.parseAlterStatistics;
        pub const parseAlterExtension = catalog_mod.parseAlterExtension;
        pub const parseAlterOperatorClass = catalog_mod.parseAlterOperatorClass;
        pub const parseAlterSchema = catalog_mod.parseAlterSchema;
        pub const parseCreateTextSearch = catalog_mod.parseCreateTextSearch;
        pub const parseAlterTextSearch = catalog_mod.parseAlterTextSearch;
        pub const parseCreateTransform = catalog_mod.parseCreateTransform;
        pub const parseAlterTrigger = catalog_mod.parseAlterTrigger;
        pub const parseAlterView = catalog_mod.parseAlterView;
        pub const parseAlterLargeObject = catalog_mod.parseAlterLargeObject;
        pub const parseAlterDefaultPrivileges = catalog_mod.parseAlterDefaultPrivileges;
        pub const parseLock = utility_mod.parseLock;
        pub const parseListen = utility_mod.parseListen;
        pub const parseNotify = utility_mod.parseNotify;
        pub const parseUnlisten = utility_mod.parseUnlisten;
        pub const parseDiscard = utility_mod.parseDiscard;
        pub const parseCheckpoint = utility_mod.parseCheckpoint;
        pub const parseLoad = utility_mod.parseLoad;
        pub const parseCluster = utility_mod.parseCluster;
        pub const parseRepack = utility_mod.parseRepack;
        pub const parseWait = utility_mod.parseWait;
        pub const parseVacuumPg = utility_mod.parseVacuumPg;
        pub const parseAnalyzePg = utility_mod.parseAnalyzePg;
        pub const parseSecurityLabel = utility_mod.parseSecurityLabel;
        pub const parseReassignOwned = utility_mod.parseReassignOwned;
        pub const parseDropOwned = utility_mod.parseDropOwned;
        pub const parseImportForeignSchema = utility_mod.parseImportForeignSchema;
        pub const parseCommentTarget = admin_mod.parseCommentTarget;
        pub const parseMysqlAccount = mysql_utility_mod.parseMysqlAccount;
        pub const parseMysqlString = mysql_utility_mod.parseMysqlString;
        pub const parseMysqlShow = mysql_utility_mod.parseMysqlShow;
        pub const parseMysqlDescribe = mysql_utility_mod.parseMysqlDescribe;
        pub const parseMysqlDescribeTable = mysql_utility_mod.parseMysqlDescribeTable;
        pub const parseMysqlSet = mysql_utility_mod.parseMysqlSet;
        pub const parseMysqlStartTransaction = mysql_utility_mod.parseMysqlStartTransaction;
        pub const parseMysqlLock = mysql_utility_mod.parseMysqlLock;
        pub const parseMysqlUnlock = mysql_utility_mod.parseMysqlUnlock;
        pub const parseMysqlTruncate = mysql_utility_mod.parseMysqlTruncate;
        pub const parseMysqlCall = mysql_utility_mod.parseMysqlCall;
        pub const parseMysqlPrepare = mysql_utility_mod.parseMysqlPrepare;
        pub const parseMysqlExecute = mysql_utility_mod.parseMysqlExecute;
        pub const parseMysqlDeallocate = mysql_utility_mod.parseMysqlDeallocate;
        pub const parseMysqlDropPrepare = mysql_utility_mod.parseMysqlDropPrepare;
        pub const parseMysqlUse = mysql_utility_mod.parseMysqlUse;
        pub const parseMysqlCreateDatabase = mysql_utility_mod.parseMysqlCreateDatabase;
        pub const parseMysqlDropDatabase = mysql_utility_mod.parseMysqlDropDatabase;
        pub const parseMysqlAlterDatabase = mysql_utility_mod.parseMysqlAlterDatabase;
        pub const parseMysqlFlush = mysql_utility_mod.parseMysqlFlush;
        pub const parseMysqlReset = mysql_utility_mod.parseMysqlReset;
        pub const parseMysqlKill = mysql_utility_mod.parseMysqlKill;
        pub const parseMysqlDo = mysql_utility_mod.parseMysqlDo;
        pub const parseMysqlHelp = mysql_utility_mod.parseMysqlHelp;
        pub const parseMysqlChecksum = mysql_utility_mod.parseMysqlChecksum;
        pub const parseMysqlTableMaintenance = mysql_utility_mod.parseMysqlTableMaintenance;
        pub const parseMysqlHandler = mysql_utility_mod.parseMysqlHandler;
        pub const parseMysqlXa = mysql_utility_mod.parseMysqlXa;
        pub const parseMysqlRenameTable = mysql_utility_mod.parseMysqlRenameTable;
        pub const parseMysqlBinlog = mysql_utility_mod.parseMysqlBinlog;
        pub const parseMysqlChangeReplication = mysql_utility_mod.parseMysqlChangeReplication;
        pub const parseMysqlReplicaControl = mysql_utility_mod.parseMysqlReplicaControl;
        pub const parseMysqlInstall = mysql_utility_mod.parseMysqlInstall;
        pub const parseMysqlUninstall = mysql_utility_mod.parseMysqlUninstall;
        pub const parseMysqlClone = mysql_utility_mod.parseMysqlClone;
        pub const parseMysqlShutdown = mysql_utility_mod.parseMysqlShutdown;
        pub const parseMysqlRestart = mysql_utility_mod.parseMysqlRestart;
        pub const parseMysqlCacheIndex = mysql_utility_mod.parseMysqlCacheIndex;
        pub const parseMysqlLoadIndex = mysql_utility_mod.parseMysqlLoadIndex;
        pub const parseMysqlExplainForConnection = mysql_utility_mod.parseMysqlExplainForConnection;
        pub const parseMysqlGrant = mysql_utility_mod.parseMysqlGrant;
        pub const parseMysqlRevoke = mysql_utility_mod.parseMysqlRevoke;
        pub const parseMysqlCreateUser = mysql_utility_mod.parseMysqlCreateUser;
        pub const parseMysqlCreateRole = mysql_utility_mod.parseMysqlCreateRole;
        pub const parseMysqlDropUser = mysql_utility_mod.parseMysqlDropUser;
        pub const parseMysqlDropRole = mysql_utility_mod.parseMysqlDropRole;
        pub const parseMysqlAlterUser = mysql_utility_mod.parseMysqlAlterUser;
        pub const parseMysqlRenameUser = mysql_utility_mod.parseMysqlRenameUser;
        pub const parseMysqlCreateView = mysql_utility_mod.parseMysqlCreateView;
        pub const parseMysqlAlterView = mysql_utility_mod.parseMysqlAlterView;
        pub const parseMysqlViewHeader = mysql_utility_mod.parseMysqlViewHeader;
        pub const parseMysqlCheckOption = mysql_utility_mod.parseMysqlCheckOption;
        pub const parseMysqlCreateRoutine = mysql_routine_mod.parseMysqlCreateRoutine;
        pub const parseMysqlCreateUdf = mysql_routine_mod.parseMysqlCreateUdf;
        pub const parseMysqlCreateTrigger = mysql_routine_mod.parseMysqlCreateTrigger;
        pub const parseMysqlCreateEvent = mysql_routine_mod.parseMysqlCreateEvent;
        pub const parseMysqlAlterRoutine = mysql_routine_mod.parseMysqlAlterRoutine;
        pub const parseMysqlAlterEvent = mysql_routine_mod.parseMysqlAlterEvent;

        pub fn init(
            arena: std.mem.Allocator,
            interner: *InternerT,
            source: []const u8,
            lexed: lexer.Result,
        ) @This() {
            return .{
                .source = source,
                .tokens = lexed.tokens,
                .lex_diag = lexed.diag,
                .arena = arena,
                .interner = interner,
            };
        }

        /// Build a Name by interning its decoded text.
        /// PostgreSQL truncates every identifier to
        /// 63 bytes (NAMEDATALEN - 1) without splitting
        /// a multibyte character, quoted and unquoted
        /// alike, so two names differing only past the
        /// bound are the same name. Truncation happens
        /// here, the one name-construction point, so
        /// resolution, duplicate detection, result
        /// column names, and printing all agree.
        pub fn internName(self: *@This(), span: Span, text: []const u8) Error!Name {
            var name_text = text;
            if (dialect_desc.pg_identifiers and name_text.len > 63) {
                var cut: usize = 63;
                // Back off to a character boundary:
                // a continuation byte at the cut means
                // the character starting before it
                // would be split.
                while (cut > 0 and name_text[cut] & 0xC0 == 0x80) cut -= 1;
                name_text = name_text[0..cut];
            }
            return .{ .span = span, .id = try self.interner.intern(name_text) };
        }

        // -- token helpers -------------------------------------------------

        pub fn cur(self: *const @This()) Token {
            return self.tokens[self.pos];
        }

        pub fn peek(self: *const @This(), n: usize) Token {
            const i = @min(self.pos + n, self.tokens.len - 1);
            return self.tokens[i];
        }

        pub fn advance(self: *@This()) Token {
            const t = self.cur();
            if (self.pos + 1 < self.tokens.len) self.pos += 1;
            return t;
        }

        pub fn at(self: *const @This(), kind: lexer.Kind) bool {
            return self.cur().kind == kind;
        }

        pub fn atEof(self: *const @This()) bool {
            return self.cur().kind == .eof;
        }

        pub fn eat(self: *@This(), kind: lexer.Kind) bool {
            if (self.at(kind)) {
                _ = self.advance();
                return true;
            }
            return false;
        }

        pub fn curKw(self: *const @This()) ?Keyword {
            const t = self.cur();
            if (t.kind != .word) return null;
            return t.keyword;
        }

        pub fn peekKw(self: *const @This(), n: usize) ?Keyword {
            const t = self.peek(n);
            if (t.kind != .word) return null;
            return t.keyword;
        }

        pub fn atKw(self: *const @This(), kw: Keyword) bool {
            return lexer.isKeyword(self.cur(), kw);
        }

        pub fn eatKw(self: *@This(), kw: Keyword) bool {
            if (self.atKw(kw)) {
                _ = self.advance();
                return true;
            }
            return false;
        }

        /// True when the current token is the given word,
        /// compared case-insensitively. For words outside
        /// the keyword table (array, lateral, tablespace).
        pub fn atWord(self: *const @This(), word: []const u8) bool {
            const t = self.cur();
            return t.kind == .word and std.ascii.eqlIgnoreCase(t.text, word);
        }

        pub fn eatWord(self: *@This(), word: []const u8) bool {
            if (self.atWord(word)) {
                _ = self.advance();
                return true;
            }
            return false;
        }

        /// True when the token at the given offset is
        /// the given word, compared case-insensitively.
        pub fn peekWordIs(self: *const @This(), offset: usize, word: []const u8) bool {
            const t = self.peek(offset);
            return t.kind == .word and std.ascii.eqlIgnoreCase(t.text, word);
        }

        /// Parse the optional sort-order and nulls-order
        /// enum fields.
        pub fn parseOrderNulls(self: *@This(), order: anytype, nulls: anytype) Error!void {
            switch (self.curKw() orelse return) {
                .asc => {
                    _ = self.advance();
                    order.* = .asc;
                },
                .desc => {
                    _ = self.advance();
                    order.* = .desc;
                },
                else => {},
            }
            if (!self.eatKw(.nulls)) return;
            switch (self.curKw() orelse return self.fail(.unexpected_token, "FIRST or LAST")) {
                .first => {
                    _ = self.advance();
                    nulls.* = .first;
                },
                .last => {
                    _ = self.advance();
                    nulls.* = .last;
                },
                else => return self.fail(.unexpected_token, "FIRST or LAST"),
            }
        }

        /// (CASCADE or RESTRICT) into the caller's field.
        pub fn parseOptBehavior(self: *@This(), out: anytype) void {
            switch (self.curKw() orelse return) {
                .cascade => {
                    _ = self.advance();
                    out.* = .cascade;
                },
                .restrict => {
                    _ = self.advance();
                    out.* = .restrict;
                },
                else => {},
            }
        }

        // -- errors --------------------------------------------------------

        pub fn fail(self: *@This(), kind: errors.Kind, expected: []const u8) Error {
            if (self.diag == null) {
                const t = self.cur();
                if (t.kind == .invalid and self.lex_diag != null) {
                    self.diag = self.lex_diag;
                } else {
                    self.diag = .{
                        .span = t.span,
                        .kind = if (t.kind == .eof and kind == .unexpected_token) .unexpected_eof else kind,
                        .expected = expected,
                        .found = t.describe(),
                    };
                }
            }
            return error.ParseError;
        }

        pub fn failAt(self: *@This(), span: Span, kind: errors.Kind, expected: []const u8) Error {
            if (self.diag == null) {
                self.diag = .{ .span = span, .kind = kind, .expected = expected, .found = "" };
            }
            return error.ParseError;
        }

        pub fn expect(self: *@This(), kind: lexer.Kind, expected: []const u8) Error!Token {
            if (self.at(kind)) return self.advance();
            return self.fail(.unexpected_token, expected);
        }

        pub fn expectKw(self: *@This(), kw: Keyword, expected: []const u8) Error!Token {
            if (self.atKw(kw)) return self.advance();
            return self.fail(.unexpected_token, expected);
        }

        pub const pushFrame = machine_mod.pushFrame;
        pub const runMachine = machine_mod.runMachine;
        pub const runEntry = machine_mod.runEntry;
        pub const runEntryOptional = machine_mod.runEntryOptional;

        // -- allocation helpers ---------------------------------------------

        pub fn create(self: *@This(), comptime T: type, value: T) Error!*T {
            if (@inComptime()) {
                // Typed comptime storage: allocator byte memory
                // cannot be dereferenced as `T` at comptime.
                comptime var storage: [1]T = undefined;
                storage[0] = value;
                return &storage[0];
            }
            const ptr = try self.arena.create(T);
            ptr.* = value;
            return ptr;
        }

        pub fn dupe(self: *@This(), text: []const u8) Error![]const u8 {
            return try self.arena.dupe(u8, text);
        }

        pub fn finishList(self: *@This(), comptime T: type, comptime N: usize, lst: *SmallVector(T, N)) Error![]T {
            return try mem.finishSlice(self.arena, T, lst.constItems());
        }

        // -- comma-separated lists (lists.zig) ------------------------------

        pub const parseCommaList = lists_mod.parseCommaList;
        pub const parseCommaListRest = lists_mod.parseCommaListRest;
        pub const parseParenCommaList = lists_mod.parseParenCommaList;
        pub const parseCommaListAlloc = lists_mod.parseCommaListAlloc;

        // -- names ----------------------------------------------------------

        /// Keywords that can never be a bare identifier.
        /// The set lives in keywords.zig (single source);
        /// construct keywords handled before name parsing
        /// (CASE, CAST, EXISTS, literals) keep their
        /// dispatch in expression primaries regardless.
        pub fn isHardReserved(kw: Keyword) bool {
            return dialect_desc.isHardReserved(kw);
        }

        /// Parse a collation name. SQLite accepts fallback
        /// keywords as collation names except the join-kind
        /// keywords and INDEXED, which its grammar reserves in
        /// this position.
        pub fn parseCollateName(self: *@This()) Error!ast.CollationName {
            if (self.curKw()) |kw| {
                switch (kw) {
                    .cross, .full, .indexed, .inner, .left, .natural, .outer, .right => {
                        return self.fail(.expected_identifier, "collation name");
                    },
                    else => {},
                }
            }
            const first = try self.parseNameOrString();
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eat(.dot)) {
                const second = try self.parseNameOrString();
                return .{ .schema = first, .name = second };
            }
            return .{ .name = first };
        }

        // -- statement dispatch --------------------------------------------------

        /// Statement handlers dispatched by leading keyword.
        const StatementHandler = *const fn (*@This(), ?ast.With) Error!Statement;

        /// Adapt a dialect hook handler (which takes a
        /// hook context) to the core handler signature.
        fn hookHandler(comptime handler: anytype) StatementHandler {
            const SelfType = @This();
            return &struct {
                fn call(self: *SelfType, _: ?ast.With) Error!Statement {
                    var ctx = self.hookCtx();
                    return handler(&ctx);
                }
            }.call;
        }

        const statement_handlers = blk: {
            var table: [@typeInfo(Keyword).@"enum".field_names.len]?StatementHandler = @splat(null);
            const entries = .{
                .{ .select, &stmtQuery },        .{ .values, &stmtQuery },
                .{ .insert, &stmtInsert },       .{ .update, &stmtUpdate },
                .{ .delete, &stmtDelete },       .{ .create, &stmtCreate },
                .{ .drop, &stmtDrop },           .{ .alter, &stmtAlter },
                .{ .begin, &stmtBegin },         .{ .commit, &stmtCommit },
                .{ .end, &stmtCommit },          .{ .rollback, &stmtRollback },
                .{ .savepoint, &stmtSavepoint }, .{ .release, &stmtRelease },
                .{ .explain, &stmtExplain },     .{ .vacuum, &stmtVacuum },
                .{ .analyze, &stmtAnalyze },     .{ .reindex, &stmtReindex },
            };
            for (entries) |entry| {
                table[@backingInt(@field(Keyword, @tagName(entry[0])))] = entry[1];
            }
            if (desc.pg_fragments) {
                const pg_entries = .{
                    .{ .merge, &stmtMerge },
                    .{ .set, &stmtSet },
                    .{ .show, &stmtShow },
                    .{ .reset, &stmtReset },
                    .{ .truncate, &stmtTruncate },
                    .{ .prepare, &stmtPrepare },
                    .{ .execute, &stmtExecute },
                    .{ .deallocate, &stmtDeallocate },
                    .{ .grant, &stmtGrant },
                    .{ .revoke, &stmtRevoke },
                    .{ .comment, &stmtComment },
                    .{ .refresh, &stmtRefresh },
                    .{ .abort, &stmtAbort },
                    .{ .start, &stmtStartTransaction },
                    .{ .call, &stmtCall },
                    .{ .do, &stmtDo },
                    .{ .declare, &stmtDeclareCursor },
                    .{ .fetch, &stmtFetch },
                    .{ .move, &stmtFetch },
                    .{ .close, &stmtCloseCursor },
                    .{ .copy, &stmtCopy },
                    .{ .lock, &stmtLock },
                    .{ .listen, &stmtListen },
                    .{ .notify, &stmtNotify },
                    .{ .unlisten, &stmtUnlisten },
                    .{ .discard, &stmtDiscard },
                    .{ .checkpoint, &stmtCheckpoint },
                    .{ .load, &stmtLoad },
                    .{ .cluster, &stmtCluster },
                    .{ .repack, &stmtRepack },
                    .{ .wait, &stmtWait },
                    .{ .analyse, &stmtAnalyze },
                    .{ .security, &stmtSecurityLabel },
                    .{ .reassign, &stmtReassignOwned },
                    .{ .import, &stmtImportForeignSchema },
                };
                for (pg_entries) |entry| {
                    table[@backingInt(@field(Keyword, @tagName(entry[0])))] = entry[1];
                }
            }
            if (desc.mysql_fragments) {
                const mysql_entries = .{
                    .{ .replace, &stmtReplace },
                    .{ .show, &stmtMysqlShow },
                    .{ .describe, &stmtMysqlDescribe },
                    .{ .desc, &stmtMysqlDescribe },
                    .{ .set, &stmtMysqlSet },
                    .{ .start, &stmtMysqlStart },
                    .{ .stop, &stmtMysqlStop },
                    .{ .lock, &stmtMysqlLock },
                    .{ .unlock, &stmtMysqlUnlock },
                    .{ .truncate, &stmtMysqlTruncate },
                    .{ .call, &stmtMysqlCall },
                    .{ .prepare, &stmtMysqlPrepare },
                    .{ .execute, &stmtMysqlExecute },
                    .{ .deallocate, &stmtMysqlDeallocate },
                    .{ .use, &stmtMysqlUse },
                    .{ .flush, &stmtMysqlFlush },
                    .{ .reset, &stmtMysqlReset },
                    .{ .kill, &stmtMysqlKill },
                    .{ .do, &stmtMysqlDo },
                    .{ .help, &stmtMysqlHelp },
                    .{ .checksum, &stmtMysqlChecksum },
                    .{ .check, &stmtMysqlMaintenance },
                    .{ .optimize, &stmtMysqlMaintenance },
                    .{ .repair, &stmtMysqlMaintenance },
                    .{ .handler, &stmtMysqlHandler },
                    .{ .xa, &stmtMysqlXa },
                    .{ .rename, &stmtMysqlRename },
                    .{ .binlog, &stmtMysqlBinlog },
                    .{ .change, &stmtMysqlChange },
                    .{ .install, &stmtMysqlInstall },
                    .{ .uninstall, &stmtMysqlUninstall },
                    .{ .clone, &stmtMysqlClone },
                    .{ .shutdown, &stmtMysqlShutdown },
                    .{ .restart, &stmtMysqlRestart },
                    .{ .cache, &stmtMysqlCache },
                    .{ .load, &stmtMysqlLoad },
                    .{ .grant, &stmtMysqlGrant },
                    .{ .revoke, &stmtMysqlRevoke },
                };
                for (mysql_entries) |entry| {
                    table[@backingInt(@field(Keyword, @tagName(entry[0])))] = entry[1];
                }
            }
            if (desc.sqlite_fragments) {
                const sqlite_entries = .{
                    .{ .replace, &stmtReplace }, .{ .pragma, &stmtPragma },
                    .{ .attach, &stmtAttach },   .{ .detach, &stmtDetach },
                };
                for (sqlite_entries) |entry| {
                    table[@backingInt(@field(Keyword, @tagName(entry[0])))] = entry[1];
                }
            }
            for (Hooks.statement_handlers) |entry| {
                table[@backingInt(@field(Keyword, @tagName(entry[0])))] = hookHandler(entry[1]);
            }
            break :blk table;
        };

        /// True when the token at the given offset can
        /// start a statement.
        pub fn peekStatementStart(self: *const @This(), offset: usize) bool {
            const t = self.peek(offset);
            if (t.kind == .lparen) return true;
            const kw = t.keyword orelse return false;
            if (kw == .with) return true;
            return statement_handlers[@backingInt(kw)] != null;
        }

        fn stmtQuery(self: *@This(), with: ?ast.With) Error!Statement {
            const q = if (with) |w| try self.parseQueryWith(w) else try self.parseQuery();
            return .{ .span = q.span, .kind = .{ .query = q } };
        }

        fn stmtInsert(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseInsert(with, false);
        }

        fn stmtReplace(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseInsert(with, true);
        }
        fn stmtMysqlShow(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlShow, .{self});
        }
        fn stmtMysqlDescribe(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlDescribe, .{self});
        }
        fn stmtMysqlSet(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlSet, .{self});
        }
        fn stmtMysqlStart(self: *@This(), _: ?ast.With) Error!Statement {
            if (self.peekWordIs(1, "transaction")) {
                return try @call(.never_inline, @TypeOf(self.*).parseMysqlStartTransaction, .{self});
            }
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlReplicaControl, .{self});
        }
        fn stmtMysqlStop(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlReplicaControl, .{self});
        }
        fn stmtMysqlLock(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlLock, .{self});
        }
        fn stmtMysqlUnlock(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlUnlock, .{self});
        }
        fn stmtMysqlTruncate(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlTruncate, .{self});
        }
        fn stmtMysqlCall(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlCall, .{self});
        }
        fn stmtMysqlPrepare(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlPrepare, .{self});
        }
        fn stmtMysqlExecute(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlExecute, .{self});
        }
        fn stmtMysqlDeallocate(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlDeallocate, .{self});
        }
        fn stmtMysqlUse(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlUse, .{self});
        }
        fn stmtMysqlFlush(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlFlush, .{self});
        }
        fn stmtMysqlReset(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlReset, .{self});
        }
        fn stmtMysqlKill(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlKill, .{self});
        }
        fn stmtMysqlDo(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlDo, .{self});
        }
        fn stmtMysqlHelp(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlHelp, .{self});
        }
        fn stmtMysqlChecksum(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlChecksum, .{self});
        }
        fn stmtMysqlMaintenance(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlTableMaintenance, .{self});
        }
        fn stmtMysqlHandler(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlHandler, .{self});
        }
        fn stmtMysqlXa(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlXa, .{self});
        }
        fn stmtMysqlRename(self: *@This(), _: ?ast.With) Error!Statement {
            if (self.peekWordIs(1, "user")) {
                return try @call(.never_inline, @TypeOf(self.*).parseMysqlRenameUser, .{self});
            }
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlRenameTable, .{self});
        }
        fn stmtMysqlGrant(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlGrant, .{self});
        }
        fn stmtMysqlRevoke(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlRevoke, .{self});
        }
        fn stmtMysqlBinlog(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlBinlog, .{self});
        }
        fn stmtMysqlChange(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlChangeReplication, .{self});
        }
        fn stmtMysqlInstall(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlInstall, .{self});
        }
        fn stmtMysqlUninstall(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlUninstall, .{self});
        }
        fn stmtMysqlClone(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlClone, .{self});
        }
        fn stmtMysqlShutdown(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlShutdown, .{self});
        }
        fn stmtMysqlRestart(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlRestart, .{self});
        }
        fn stmtMysqlCache(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlCacheIndex, .{self});
        }
        fn stmtMysqlLoad(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlLoadIndex, .{self});
        }

        fn stmtUpdate(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseUpdate(with);
        }

        fn stmtDelete(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseDelete(with);
        }

        fn stmtMerge(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseMerge(with);
        }

        fn stmtSet(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseSet, .{self});
        }

        fn stmtShow(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseShow, .{self});
        }

        fn stmtReset(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseReset, .{self});
        }

        fn stmtTruncate(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseTruncate, .{self});
        }

        fn stmtPrepare(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parsePrepare, .{self});
        }

        fn stmtExecute(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseExecute, .{self});
        }

        fn stmtDeallocate(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseDeallocate, .{self});
        }

        fn stmtGrant(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseGrant, .{self});
        }

        fn stmtRevoke(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseRevoke, .{self});
        }

        fn stmtComment(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseComment, .{self});
        }

        fn stmtRefresh(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseRefreshMaterializedView, .{self});
        }

        fn stmtAbort(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseAbort, .{self});
        }

        fn stmtStartTransaction(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseStartTransaction, .{self});
        }

        fn stmtCall(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseCall, .{self});
        }

        fn stmtDo(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseDo, .{self});
        }

        fn stmtDeclareCursor(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseDeclareCursor, .{self});
        }

        fn stmtFetch(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseFetch, .{self});
        }

        fn stmtCloseCursor(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseCloseCursor, .{self});
        }

        fn stmtCopy(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseCopy, .{self});
        }

        fn stmtLock(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseLock, .{self});
        }

        fn stmtListen(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseListen, .{self});
        }

        fn stmtNotify(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseNotify, .{self});
        }

        fn stmtUnlisten(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseUnlisten, .{self});
        }

        fn stmtDiscard(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseDiscard, .{self});
        }

        fn stmtCheckpoint(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseCheckpoint, .{self});
        }

        fn stmtLoad(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseLoad, .{self});
        }

        fn stmtCluster(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseCluster, .{self});
        }

        fn stmtRepack(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseRepack, .{self});
        }

        fn stmtWait(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseWait, .{self});
        }

        fn stmtSecurityLabel(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseSecurityLabel, .{self});
        }

        fn stmtReassignOwned(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseReassignOwned, .{self});
        }

        fn stmtImportForeignSchema(self: *@This(), _: ?ast.With) Error!Statement {
            return try @call(.never_inline, @TypeOf(self.*).parseImportForeignSchema, .{self});
        }

        fn stmtCreate(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseCreate();
        }

        fn stmtDrop(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseDrop();
        }

        fn stmtAlter(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseAlter();
        }

        fn stmtBegin(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseBegin();
        }

        fn stmtCommit(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseCommit();
        }

        fn stmtRollback(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseRollback();
        }

        fn stmtSavepoint(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            return .{ .span = start.span, .kind = .{ .savepoint = try self.parseNameOrString() } };
        }

        fn stmtRelease(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            if (desc.mysql_fragments) {
                // RELEASE SAVEPOINT name; the bare
                // RELEASE name form is not MySQL.
                _ = try self.expectKw(.savepoint, "SAVEPOINT");
                return .{ .span = start.span, .kind = .{ .release = try self.parseNameLoose() } };
            }
            _ = self.eatKw(.savepoint);
            return .{ .span = start.span, .kind = .{ .release = try self.parseNameOrString() } };
        }

        fn stmtExplain(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseExplain();
        }

        fn stmtPragma(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parsePragma();
        }

        fn stmtVacuum(self: *@This(), _: ?ast.With) Error!Statement {
            if (desc.pg_fragments) {
                return try @call(.never_inline, @TypeOf(self.*).parseVacuumPg, .{self});
            }
            return try self.parseVacuum();
        }

        fn stmtAnalyze(self: *@This(), _: ?ast.With) Error!Statement {
            if (desc.mysql_fragments) {
                return try @call(.never_inline, @TypeOf(self.*).parseMysqlTableMaintenance, .{self});
            }
            if (desc.pg_fragments) {
                return try @call(.never_inline, @TypeOf(self.*).parseAnalyzePg, .{self});
            }
            const start = self.advance();
            var name: ?QualifiedName = null;
            if (self.atNameStart() or self.at(.string)) name = try self.parseQualifiedNameOrString();
            return .{ .span = start.span, .kind = .{ .analyze = .{ .name = name } } };
        }

        fn stmtReindex(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            var r: ast.Statement.Reindex = .{};
            if (!desc.pg_fragments) {
                if (self.atNameStart() or self.at(.string))
                    r.name = try self.parseQualifiedNameOrString();
                return .{ .span = start.span, .kind = .{ .reindex = r } };
            }
            // PostgreSQL: REINDEX [(options)]
            // {INDEX|TABLE|SCHEMA|DATABASE|SYSTEM}
            // [CONCURRENTLY] [name], and the legacy
            // bare REINDEX [name].
            if (self.eat(.lparen)) {
                while (true) {
                    if (self.eatWord("verbose")) {
                        r.verbose = true;
                    } else if (self.eatWord("concurrently")) {
                        r.concurrently = true;
                    } else if (self.eatWord("tablespace")) {
                        r.tablespace = try self.parseName();
                    } else {
                        return self.fail(.unexpected_token, "REINDEX option");
                    }
                    if (!self.eat(.comma)) break;
                }
                _ = try self.expect(.rparen, "')'");
            }
            if (self.eatKw(.index)) {
                r.kind = .index;
            } else if (self.eatKw(.table)) {
                r.kind = .table;
            } else if (self.eatWord("schema")) {
                r.kind = .schema;
            } else if (self.eatKw(.database)) {
                r.kind = .database;
            } else if (self.eatWord("system")) {
                r.kind = .system;
            }
            if (self.eatWord("concurrently")) r.concurrently = true;
            if (self.atNameStart() or self.at(.string))
                r.name = try self.parseQualifiedNameOrString();
            return .{ .span = start.span, .kind = .{ .reindex = r } };
        }

        fn stmtAttach(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseAttach();
        }

        fn stmtDetach(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            _ = self.eatKw(.database);
            return .{ .span = start.span, .kind = .{ .detach = try self.parseExpr() } };
        }

        /// The schema name of ATTACH: an identifier, a
        /// string, NULL, or a parameter (SQLite binds
        /// the schema name as a value).
        pub fn parseAttachName(self: *@This()) Error!Name {
            const tok = self.cur();
            switch (tok.kind) {
                .question, .dollar_param, .at_param, .colon_param => {
                    _ = self.advance();
                    return try self.internName(tok.span, tok.text);
                },
                else => {},
            }
            if (self.atKw(.null)) {
                _ = self.advance();
                return try self.internName(tok.span, tok.text);
            }
            return self.parseNameOrString();
        }

        pub fn parseStatement(self: *@This()) Error!Statement {
            if (self.at(.invalid)) return self.fail(.unexpected_token, "");
            if (self.atKw(.with)) {
                const with = try self.parseWith();
                // After WITH, only DML and query handlers are valid.
                if (self.curKw()) |kw| {
                    // WITH RECURSIVE is not supported
                    // for MERGE in PostgreSQL.
                    if (kw == .merge and with.recursive and
                        dialect_desc.pg_fragments)
                        return self.fail(.unexpected_token, "SELECT, INSERT, UPDATE, or DELETE after WITH RECURSIVE");
                    switch (kw) {
                        .insert, .replace, .update, .delete, .merge => {
                            // SQLite trigger bodies allow WITH
                            // only before SELECT.
                            if (self.in_trigger_body)
                                return self.fail(.unexpected_token, "WITH before INSERT, UPDATE, or DELETE in a trigger body");
                            // REPLACE is SQLite-only and
                            // MERGE PostgreSQL-only; the
                            // other dialect has no handler.
                            const handler = statement_handlers[@backingInt(kw)] orelse
                                return self.fail(.unexpected_token, "SELECT, INSERT, UPDATE, or DELETE after WITH");
                            return try handler(self, with);
                        },
                        else => {},
                    }
                }
                return try stmtQuery(self, with);
            }
            if (self.at(.lparen)) return try stmtQuery(self, null);
            const kw = self.curKw() orelse return self.fail(.expected_statement, "");
            const handler = statement_handlers[@backingInt(kw)] orelse
                return self.fail(.expected_statement, "");
            return try handler(self, null);
        }

        /// Parse all statements in the input. Empty statements (stray
        /// semicolons) are skipped.
        pub fn parseStatements(self: *@This()) Error![]Statement {
            var stmts: SmallVector(Statement, 4) = .{};
            while (true) {
                while (self.eat(.semicolon)) {}
                if (self.atEof()) break;
                var stmt = try self.parseStatement();
                // A statement's span covers its full
                // extent: first token through last
                // consumed token.
                if (self.pos > 0) {
                    stmt.span = stmt.span.join(self.tokens[self.pos - 1].span);
                }
                try stmts.append(self.arena, stmt);
                if (!self.at(.semicolon) and !self.atEof()) {
                    return self.fail(.unexpected_token, "';' or end of input");
                }
            }
            return try self.finishList(Statement, 4, &stmts);
        }
    };
}

/// The runtime parser: `ParserType` over the allocator-backed
/// interner in the SQLite dialect.
pub const Parser = ParserType(interner_mod.Interner, dialect_mod.descForMode(.sqlite));

/// The parser type for a dialect mode.
pub fn ParserFor(comptime mode: dialect_mod.Mode) type {
    return ParserType(interner_mod.Interner, dialect_mod.descForMode(mode));
}

test "parser runs at comptime" {
    const ok = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        var buf: [256 * 1024]u8 align(64) = undefined;
        var bump = mem.ComptimeBump.init(&buf);
        const alloc = bump.allocator();
        var interner_state = interner_mod.ComptimeInterner.init();
        const src = "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL); " ++
            "SELECT name FROM people WHERE id = 1 AND name <> 'x'";
        const lexed = try lexer.lexWithOptions(alloc, src, lexer.Options.fromDesc(dialect_mod.descForMode(.sqlite)));
        var p = ParserType(interner_mod.ComptimeInterner, dialect_mod.descForMode(.sqlite)).init(alloc, &interner_state, src, lexed);
        const stmts = try p.parseStatements();
        const col = stmts[0].kind.create_table.columns.constItems()[1];
        break :blk stmts.len == 2 and
            std.mem.eql(u8, interner_state.str(col.name.id), "name") and
            stmts[1].kind == .query;
    };
    try std.testing.expect(ok);
}
