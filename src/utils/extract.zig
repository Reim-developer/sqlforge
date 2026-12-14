//! Syntactic identifier extraction: a role-mapping
//! layer over the context-aware reflective walker
//! (`ast.walk.walkCtx`).
//!
//! Traversal shape lives in exactly one place, the
//! walker. This module only classifies: every
//! identifier occurrence's role derives from the
//! context it was reached through (enclosing struct,
//! field, union variant) via the comptime mapping
//! tables below. A `Name` or `QualifiedName` context
//! with no mapping is a compile error, so a new AST
//! field carrying a name cannot be silently missed:
//! extraction fails to build until the role is
//! stated.
//!
//! Two groupings need more than a role lookup and
//! stay hand-written: a `QualifiedName` emits one
//! occurrence (principal name, qualifier, whole-name
//! span) and prunes its parts, and a qualified
//! definition name additionally emits its schema
//! part as a `schema_reference`, matching the
//! checker's separate validation of that part. A
//! `TypeName` likewise emits one occurrence.
//!
//! Occurrences are emitted in AST traversal order.
//! The collect helpers in `utils.zig` sort by span,
//! so collected occurrences are in source order.

const std = @import("std");
const ast = @import("ast");
const utils = @import("utils.zig");

const Name = ast.Name;
const QualifiedName = ast.QualifiedName;
const TypeName = ast.TypeName;
const Expr = ast.Expr;
const Statement = ast.Statement;
const WalkAction = ast.walk.WalkAction;

const ColumnDef = ast.ColumnDef;
const CreateTable = ast.CreateTable;
const CreateView = ast.CreateView;
const CreateIndex = ast.CreateIndex;
const CreateTrigger = ast.CreateTrigger;
const CreateVirtualTable = ast.CreateVirtualTable;
const Cte = ast.Cte;
const TableAlias = ast.TableAlias;
const Insert = ast.Insert;
const Assignment = ast.Assignment;
const ReturningAlias = ast.Returning.Alias;
const ForeignKey = ast.ForeignKey;
const TableConstraint = ast.TableConstraint;
const IndexedColumn = ast.IndexedColumn;
const ColumnConstraint = ast.ColumnConstraint;
const AlterTable = ast.AlterTable;
const Drop = ast.Drop;
const Begin = ast.Begin;
const Commit = ast.Commit;
const Rollback = ast.Rollback;
const Explain = ast.Explain;
const Pragma = ast.Pragma;
const FunctionCall = ast.FunctionCall;
const Window = ast.Window;
const WindowDef = ast.WindowDef;
const SelectItem = ast.SelectItem;
const SelectCore = ast.SelectCore;
const TableExpr = ast.TableExpr;
const LockingClause = ast.LockingClause;
const SearchClause = ast.SearchClause;
const CycleClause = ast.CycleClause;
const TableSample = ast.TableSample;
const JsonExpr = ast.JsonExpr;
const JsonTable = ast.JsonTable;
const XmlExpr = ast.XmlExpr;
const XmlTable = ast.XmlTable;
const InsertTarget = ast.InsertTarget;
const OfType = ast.OfType;

const AliasedExpr = SelectItem.AliasedExpr;
const TableRef = TableExpr.TableRef;
const Join = TableExpr.Join;
const JoinConstraint = TableExpr.Constraint;
const IntoTarget = SelectCore.IntoTarget;
const TriggerEvent = CreateTrigger.Event;
const Execute = CreateTrigger.Execute;
const Target = Insert.Target;
const RenameColumn = AlterTable.RenameColumn;
const DropColumn = AlterTable.DropColumn;
const AlterColumn = AlterTable.AlterColumn;
const DropConstraint = AlterTable.DropConstraint;
const AlterAction = AlterTable.Action;
const AttachPartition = AlterTable.AttachPartition;
const DetachPartition = AlterTable.DetachPartition;
const SequenceOptions = ast.SequenceOptions;
const PartitionSpec = ast.PartitionSpec;
const PartitionStrategy = PartitionSpec.Strategy;
const PartitionOf = ast.PartitionOf;
const PartitionColumn = ast.PartitionColumn;
const StorageParam = ast.StorageParam;
const ForeignKeyConstraint = TableConstraint.ForeignKeyConstraint;
const ExplainOption = Explain.Option;
const Vacuum = Statement.Vacuum;
const Analyze = Statement.Analyze;
const Reindex = Statement.Reindex;
const Attach = Statement.Attach;
const Extract = Expr.Extract;
const Field = Expr.Field;
const Collate = Expr.Collate;
const In = Expr.In;
const InSource = Expr.InSource;
const NamedArg = FunctionCall.Arg.Named;
const FunctionArg = ast.FunctionArg;
const CreateFunction = ast.CreateFunction;
const FunctionOptions = ast.FunctionOptions;
const TableColumn = ast.FunctionReturns.TableColumn;
const SetClause = FunctionOptions.SetClause;
const CreateType = ast.CreateType;
const CompositeAttr = CreateType.CompositeAttr;
const RangeOptions = CreateType.RangeOptions;
const BaseOptions = CreateType.BaseOptions;
const CreateDomain = ast.CreateDomain;
const DomainConstraint = CreateDomain.DomainConstraint;
const CreateSchema = ast.CreateSchema;
const CreateSequence = ast.CreateSequence;
const CreateExtension = ast.CreateExtension;
const CreateOperatorClass = ast.CreateOperatorClass;
const CreateOperatorFamily = ast.CreateOperatorFamily;
const OperatorElement = CreateOperatorClass.Operator;
const OperatorFunction = CreateOperatorClass.Function;
const OperatorPurpose = OperatorElement.Purpose;
const OperatorName = ast.OperatorName;
const ConstraintKey = TableConstraint.Key;
const Exclude = TableConstraint.Exclude;
const RenameConstraint = AlterTable.RenameConstraint;
const ReplicaIdentity = AlterTable.ReplicaIdentity;
const TriggerState = AlterTable.TriggerState;
const RuleState = AlterTable.RuleState;
const FdwOption = AlterTable.FdwOption;
const AlterIndex = ast.AlterIndex;
const AlterIndexColumn = AlterIndex.AlterColumn;
const DependsOnExtension = AlterIndex.DependsOnExtension;
const AlterSequence = ast.AlterSequence;
const AlterType = ast.AlterType;
const AlterDomain = ast.AlterDomain;
const AlterFunction = ast.AlterFunction;
const AddAttribute = AlterType.AddAttribute;
const AlterAttribute = AlterType.AlterAttribute;
const DropAttribute = AlterType.DropAttribute;
const RenameAttribute = AlterType.RenameAttribute;
const MergeInsertAction = ast.Merge.InsertAction;
const SetStmt = ast.SetStmt;
const ShowStmt = ast.ShowStmt;
const ResetStmt = ast.ResetStmt;
const Prepare = ast.Prepare;
const ExecuteStmt = ast.ExecuteStmt;
const Deallocate = ast.Deallocate;
const Grant = ast.Grant;
const GrantPrivilege = Grant.Privilege;
const GrantGrantee = Grant.Grantee;
const GrantFunctionSignature = Grant.FunctionSignature;
const Comment = ast.Comment;
const CommentNamedOnTable = Comment.NamedOnTable;
const CommentNamedOnDomain = Comment.NamedOnDomain;
const CommentOperatorClassName = Comment.OperatorClassName;
const CommentTransform = Comment.Transform;
const CreateRule = ast.CreateRule;
const AlterRule = ast.AlterRule;
const CreatePolicy = ast.CreatePolicy;
const AlterPolicy = ast.AlterPolicy;
const CreateRole = ast.CreateRole;
const AlterRole = ast.AlterRole;
const RoleOptions = ast.RoleOptions;
const RuleNotify = CreateRule.Notify;
const CreateMaterializedView = ast.CreateMaterializedView;
const AlterMaterializedView = ast.AlterMaterializedView;
const RefreshMaterializedView = ast.RefreshMaterializedView;
const CreateCast = ast.CreateCast;
const CreateOperator = ast.CreateOperator;
const AlterOperator = ast.AlterOperator;
const CreateAggregate = ast.CreateAggregate;
const AlterAggregate = ast.AlterAggregate;
const Utility = ast.Utility;
const AggregateOptions = CreateAggregate.Options;

const Ref = utils.Ref;
const Role = utils.Role;
const Span = utils.Span;

const Error = error{OutOfMemory};

pub fn walkStatement(
    stmt: *const Statement,
    ctx: anytype,
    comptime visit_fn: fn (@TypeOf(ctx), Ref) Error!void,
) error{OutOfMemory}!void {
    const Extractor = struct {
        ctx: @TypeOf(ctx),

        pub const Error = error{OutOfMemory};

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) error{OutOfMemory}!WalkAction {
            if (T == Name) {
                switch (comptime nameRole(P, field, U, variant)) {
                    // Names inside a QualifiedName or
                    // TypeName are covered by that node's
                    // grouped occurrence; the walker
                    // prunes those subtrees, so this
                    // branch is unreachable at runtime.
                    .grouped => {},
                    .role => |role| try self.emitName(role, node.*),
                }
                return .skip;
            }
            if (T == QualifiedName) {
                switch (comptime qnRole(P, field, U, variant)) {
                    .plain => |role| try self.emitQualified(role, node.*),
                    .definition => |role| try self.emitQualifiedDefinition(role, node.*),
                    .drop_name => try self.emitQualified(dropRole(parent.?), node.*),
                }
                return .skip;
            }
            if (T == TypeName) {
                try self.emitTypeName(node);
                return .skip;
            }
            if (T == Expr and node.kind == .parameter) {
                switch (node.kind.parameter) {
                    .named => |named| {
                        // The name span excludes the one-byte
                        // sigil at the expression span start.
                        const name_span = Span{
                            .start = node.span.start + 1,
                            .len = node.span.len - 1,
                        };
                        try self.emit(.parameter, .{ .span = name_span, .id = named.name }, node.span, null);
                    },
                    .anonymous, .indexed, .dollar => {},
                }
            }
            return .descend;
        }

        fn emit(self: *@This(), role: Role, name: Name, span: Span, qualifier: ?Name) error{OutOfMemory}!void {
            try visit_fn(self.ctx, .{
                .role = role,
                .name = name,
                .span = span,
                .qualifier = qualifier,
                .state = if (role.isDefinition()) .definition else .syntactic,
            });
        }

        fn emitName(self: *@This(), role: Role, name: Name) error{OutOfMemory}!void {
            try self.emit(role, name, name.span, null);
        }

        fn emitQualified(self: *@This(), role: Role, qn: QualifiedName) error{OutOfMemory}!void {
            const parts = qn.parts.constItems();
            const qualifier: ?Name = if (parts.len >= 2) parts[parts.len - 2] else null;
            try self.emit(role, qn.last(), qn.span, qualifier);
        }

        /// A qualified definition name: the schema part
        /// is its own reference occurrence (the checker
        /// validates it separately), emitted before the
        /// definition occurrence.
        fn emitQualifiedDefinition(self: *@This(), role: Role, qn: QualifiedName) error{OutOfMemory}!void {
            const parts = qn.parts.constItems();
            if (parts.len >= 2) try self.emitName(.schema_reference, parts[0]);
            try self.emitQualified(role, qn);
        }

        fn emitTypeName(self: *@This(), ty: *const TypeName) error{OutOfMemory}!void {
            const names = ty.names.constItems();
            if (names.len == 0) return;
            const qualifier: ?Name = if (names.len >= 2) names[names.len - 2] else null;
            try self.emit(.type_name, names[names.len - 1], ty.span, qualifier);
        }
    };
    var extractor: Extractor = .{ .ctx = ctx };
    try ast.walk.walkCtx(stmt, &extractor);
}

/// The role of a DROP name depends on the statement's
/// kind field, read from the parent at runtime.
fn dropRole(drop: *const Drop) Role {
    return switch (drop.kind) {
        .table, .view, .foreign_table => .table_reference,
        .index => .index_reference,
        .trigger => .trigger_reference,
        .function, .procedure, .aggregate => .function_reference,
        .type, .domain => .type_name,
        .schema => .schema_reference,
        .sequence => .sequence_name,
        .extension => .extension_name,
        .cast, .operator => .type_name,
        .operator_class, .operator_family => .operator_class_reference,
        .materialized_view => .table_reference,
        .rule => .rule_reference,
        .policy => .policy_reference,
        .role, .user, .group => .role_reference,
        .publication => .publication_name,
        .subscription => .subscription_name,
        .foreign_data_wrapper => .foreign_data_wrapper_name,
        .server => .foreign_server_name,
        .access_method => .access_method,
        .language => .language_name,
        .tablespace => .tablespace_name,
        .collation => .collation_reference,
        .conversion => .conversion_name,
        .database => .database_name,
        .event_trigger, .event => .trigger_reference,
        .statistics => .statistics_name,
        .routine => .function_reference,
        .text_search_configuration, .text_search_dictionary, .text_search_parser, .text_search_template => .text_search_name,
        .transform => .type_name,
    };
}

fn isField(comptime field: ?[]const u8, comptime name: []const u8) bool {
    return field != null and std.mem.eql(u8, field.?, name);
}

fn isVariant(comptime variant: ?[]const u8, comptime name: []const u8) bool {
    return variant != null and std.mem.eql(u8, variant.?, name);
}

const NameMapping = union(enum) { role: Role, grouped };

/// Role of a `Name` reached through (parent struct,
/// field, union variant). Unmapped contexts are a
/// compile error: a new name-bearing AST field must
/// state its role here.
fn nameRole(
    comptime P: type,
    comptime field: ?[]const u8,
    comptime U: type,
    comptime variant: ?[]const u8,
) NameMapping {
    if (P == QualifiedName or P == TypeName) return .grouped;

    if (P == ColumnDef and isField(field, "name")) return .{ .role = .column_definition };
    if (P == CreateTable and isField(field, "as_columns")) return .{ .role = .column_definition };
    if (P == CreateTable and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == Cte and isField(field, "name")) return .{ .role = .cte_definition };
    if (P == Cte and isField(field, "columns")) return .{ .role = .column_definition };
    if (P == LockingClause and isField(field, "of")) return .{ .role = .table_reference };
    if (P == SearchClause and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == SearchClause and isField(field, "set_name")) return .{ .role = .column_definition };
    if (P == CycleClause and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == CycleClause and isField(field, "set_name")) return .{ .role = .column_definition };
    if (P == CycleClause and isField(field, "using_name")) return .{ .role = .column_definition };
    if (P == CreateView and isField(field, "columns")) return .{ .role = .column_definition };
    if (P == TableAlias and isField(field, "name")) return .{ .role = .alias_definition };
    if (P == Join and isField(field, "using_alias")) return .{ .role = .alias_definition };
    if (P == ast.CreateAggregate.Options.Unknown and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.Update and isField(field, "current_of")) return .{ .role = .cursor_reference };
    if (P == ast.Delete and isField(field, "current_of")) return .{ .role = .cursor_reference };
    if (P == TableAlias and isField(field, "columns")) return .{ .role = .column_definition };
    if (P == Insert and isField(field, "alias")) return .{ .role = .alias_definition };
    if (P == Insert and isField(field, "columns")) return .{ .role = .column_target };
    if (P == InsertTarget and isField(field, "name")) return .{ .role = .column_target };
    if (P == InsertTarget and isField(field, "path") and isVariant(variant, "field")) return .{ .role = .field_reference };
    if (P == JsonExpr.Passing and isField(field, "name")) return .{ .role = .parameter_definition };
    if (P == JsonTable and isField(field, "path_name")) return .{ .role = .alias_definition };
    if (P == JsonTable and isField(field, "columns") and isVariant(variant, "ordinality")) return .{ .role = .column_definition };
    if (P == JsonTable.Regular and isField(field, "name")) return .{ .role = .column_definition };
    if (P == JsonTable.Exists and isField(field, "name")) return .{ .role = .column_definition };
    if (P == JsonTable.Nested and isField(field, "path_name")) return .{ .role = .alias_definition };
    if (P == JsonTable.Nested and isField(field, "columns") and isVariant(variant, "ordinality")) return .{ .role = .column_definition };
    if (P == XmlExpr.Element and isField(field, "name")) return .{ .role = .alias_definition };
    if (P == XmlExpr.Pi and isField(field, "name")) return .{ .role = .alias_definition };
    if (P == XmlExpr.NamedOpt and isField(field, "name")) return .{ .role = .alias_definition };
    if (P == XmlExpr.Namespace and isField(field, "alias")) return .{ .role = .alias_definition };
    if (P == XmlTable.Column and isField(field, "name")) return .{ .role = .column_definition };
    if (P == CreateTrigger.Referencing and isField(field, "name")) return .{ .role = .alias_definition };
    if (P == MergeInsertAction and isField(field, "columns")) return .{ .role = .column_target };
    if (P == Assignment and isField(field, "columns")) return .{ .role = .column_target };
    if (P == ReturningAlias and isField(field, "name")) return .{ .role = .alias_definition };
    if (P == AliasedExpr and isField(field, "alias")) return .{ .role = .alias_definition };
    if (P == ForeignKey and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == ForeignKeyConstraint and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == CreateIndex and isField(field, "include")) return .{ .role = .column_reference };
    if (P == CreateIndex and isField(field, "method")) return .{ .role = .index_method };
    if (P == CreateIndex and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == ConstraintKey and isField(field, "include")) return .{ .role = .column_reference };
    if (P == ConstraintKey and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == Exclude and isField(field, "method")) return .{ .role = .index_method };
    if (P == Exclude and isField(field, "include")) return .{ .role = .column_reference };
    if (P == Exclude and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == Reindex and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == CreateTrigger and isField(field, "events") and U == TriggerEvent and isVariant(variant, "update")) return .{ .role = .column_reference };
    if (P == Join and isField(field, "constraint") and U == JoinConstraint and isVariant(variant, "using")) return .{ .role = .column_reference };
    if (P == IndexedColumn and isField(field, "kind") and U == IndexedColumn.Kind and isVariant(variant, "column")) return .{ .role = .column_reference };
    if (P == IndexedColumn and isField(field, "collate")) return .{ .role = .collation_reference };
    if (P == ColumnConstraint and isField(field, "name")) return .{ .role = .constraint_definition };
    if (P == ColumnConstraint and isField(field, "kind") and U == ColumnConstraint.Kind and isVariant(variant, "collate")) return .{ .role = .collation_reference };
    if (P == TableConstraint and isField(field, "name")) return .{ .role = .constraint_definition };
    if (P == Target and isField(field, "constraint_name")) return .{ .role = .constraint_reference };
    if (P == DropConstraint and isField(field, "name")) return .{ .role = .constraint_reference };
    if (P == WindowDef and isField(field, "name")) return .{ .role = .window_definition };
    if (P == Window and isField(field, "name")) return .{ .role = .window_reference };
    if (P == CreateVirtualTable and isField(field, "module")) return .{ .role = .module_name };
    if (P == Pragma and isField(field, "schema")) return .{ .role = .schema_reference };
    if (P == Pragma and isField(field, "name")) return .{ .role = .pragma_name };
    if (P == Vacuum and isField(field, "schema")) return .{ .role = .schema_reference };
    if (P == Attach and isField(field, "name")) return .{ .role = .schema_definition };
    if (P == ExplainOption and isField(field, "name")) return .{ .role = .explain_option };
    if (P == Begin and isField(field, "name")) return .{ .role = .transaction_name };
    if (P == Commit and isField(field, "name")) return .{ .role = .transaction_name };
    if (P == Rollback and isField(field, "name")) return .{ .role = .transaction_name };
    if (P == Rollback and isField(field, "to_savepoint")) return .{ .role = .savepoint_reference };
    if (P == Statement and isField(field, "kind") and U == Statement.Kind and isVariant(variant, "savepoint")) return .{ .role = .savepoint_definition };
    if (P == Statement and isField(field, "kind") and U == Statement.Kind and isVariant(variant, "release")) return .{ .role = .savepoint_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "rename_to")) return .{ .role = .table_definition };
    if (P == RenameColumn and isField(field, "from")) return .{ .role = .column_reference };
    if (P == RenameColumn and isField(field, "to")) return .{ .role = .column_definition };
    if (P == DropColumn and isField(field, "name")) return .{ .role = .column_reference };
    if (P == AlterColumn and isField(field, "name")) return .{ .role = .column_reference };
    if (P == TableRef and isField(field, "indexed_by")) return .{ .role = .index_reference };
    if (P == Extract and isField(field, "field")) return .{ .role = .extract_field };
    if (P == Field and isField(field, "name")) return .{ .role = .field_reference };
    if (P == Collate and isField(field, "name")) return .{ .role = .collation_reference };
    if (P == NamedArg and isField(field, "name")) return .{ .role = .named_argument };
    if (P == CreateTable and isField(field, "access_method")) return .{ .role = .access_method };
    if (P == PartitionColumn and isField(field, "name")) return .{ .role = .column_reference };
    if (P == PartitionSpec and isField(field, "strategy") and U == PartitionStrategy and isVariant(variant, "other")) return .{ .role = .partition_strategy };
    if (P == FunctionArg and isField(field, "name")) return .{ .role = .parameter_definition };
    if (P == TableColumn and isField(field, "name")) return .{ .role = .column_definition };
    if (P == FunctionOptions and isField(field, "language")) return .{ .role = .language_name };
    if (P == CompositeAttr and isField(field, "name")) return .{ .role = .column_definition };
    if (P == CompositeAttr and isField(field, "collate")) return .{ .role = .collation_reference };
    if (P == RangeOptions and isField(field, "collation")) return .{ .role = .collation_reference };
    if (P == DomainConstraint and isField(field, "name")) return .{ .role = .constraint_definition };
    if (P == DomainConstraint and isField(field, "kind") and U == DomainConstraint.Kind and isVariant(variant, "collate")) return .{ .role = .collation_reference };
    if (P == CreateSchema and isField(field, "name")) return .{ .role = .schema_definition };
    if (P == CreateSchema and isField(field, "authorization")) return .{ .role = .role_reference };
    if (P == CreateExtension and isField(field, "name")) return .{ .role = .extension_name };
    if (P == CreateExtension and isField(field, "schema")) return .{ .role = .schema_reference };
    if (P == CreateOperatorClass and isField(field, "method")) return .{ .role = .index_method };
    if (P == CreateOperatorFamily and isField(field, "method")) return .{ .role = .index_method };
    if (P == OperatorName and isField(field, "schema")) return .{ .role = .schema_reference };
    if (P == Drop and isField(field, "method")) return .{ .role = .index_method };
    if (P == AlterTable and isField(field, "all_in_tablespace")) return .{ .role = .tablespace_name };
    if (P == AlterTable and isField(field, "owned_by")) return .{ .role = .role_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "validate_constraint")) return .{ .role = .constraint_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "cluster_on")) return .{ .role = .index_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "set_tablespace")) return .{ .role = .tablespace_name };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "set_access_method")) return .{ .role = .access_method };
    if (P == RenameConstraint and isField(field, "from")) return .{ .role = .constraint_reference };
    if (P == RenameConstraint and isField(field, "to")) return .{ .role = .constraint_definition };
    if (P == ReplicaIdentity and isField(field, "using_index")) return .{ .role = .index_reference };
    if (P == AlterTable and isField(field, "actions") and isVariant(variant, "using_index")) return .{ .role = .index_reference };
    if (P == TriggerState and isField(field, "target")) return .{ .role = .trigger_reference };
    if (P == RuleState and isField(field, "name")) return .{ .role = .rule_reference };
    if (P == FdwOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == AlterIndex and isField(field, "all_in_tablespace")) return .{ .role = .tablespace_name };
    if (P == AlterIndex and isField(field, "owned_by")) return .{ .role = .role_reference };
    if (P == AlterIndex and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .index_definition };
    if (P == AlterIndex and isField(field, "action") and isVariant(variant, "set_tablespace")) return .{ .role = .tablespace_name };
    if (P == AlterIndex and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == DependsOnExtension and isField(field, "name")) return .{ .role = .extension_name };
    if (P == AlterIndexColumn and isField(field, "column")) return .{ .role = .column_reference };
    if (P == AlterTable.SetType and isField(field, "collate")) return .{ .role = .collation_reference };
    if ((P == AlterSequence or P == AlterType or P == AlterDomain or P == AlterFunction) and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .table_definition };
    if ((P == AlterSequence or P == AlterType or P == AlterDomain or P == AlterFunction) and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if ((P == AlterSequence or P == AlterType or P == AlterDomain or P == AlterFunction) and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == AlterDomain and isField(field, "action") and isVariant(variant, "validate_constraint")) return .{ .role = .constraint_reference };
    if (P == AddAttribute and isField(field, "name")) return .{ .role = .column_definition };
    if (P == AddAttribute and isField(field, "collate")) return .{ .role = .collation_reference };
    if (P == AlterAttribute and isField(field, "name")) return .{ .role = .column_reference };
    if (P == AlterAttribute and isField(field, "collate")) return .{ .role = .collation_reference };
    if (P == DropAttribute and isField(field, "name")) return .{ .role = .column_reference };
    if (P == RenameAttribute and isField(field, "from")) return .{ .role = .column_reference };
    if (P == RenameAttribute and isField(field, "to")) return .{ .role = .column_definition };
    if (P == AlterDomain.DropConstraint and isField(field, "name")) return .{ .role = .constraint_reference };
    if (P == AlterDomain.RenameConstraint and isField(field, "from")) return .{ .role = .constraint_reference };
    if (P == AlterDomain.RenameConstraint and isField(field, "to")) return .{ .role = .constraint_definition };
    if (P == AlterColumn and isField(field, "action") and isVariant(variant, "set_storage")) return .{ .role = .storage_parameter };
    if (P == SetStmt and isField(field, "kind") and U == SetStmt.Kind and isVariant(variant, "role")) return .{ .role = .role_reference };
    if (P == SetStmt and isField(field, "kind") and U == SetStmt.Kind and isVariant(variant, "session_authorization")) return .{ .role = .role_reference };
    if (P == Prepare and isField(field, "name")) return .{ .role = .prepared_definition };
    if (P == ExecuteStmt and isField(field, "name")) return .{ .role = .prepared_reference };
    if (P == Deallocate and isField(field, "name")) return .{ .role = .prepared_reference };
    if (P == Grant and isField(field, "kind") and U == Grant.Kind and isVariant(variant, "roles")) return .{ .role = .role_reference };
    if (P == Grant.Privileges and isField(field, "all")) return .{ .role = .column_reference };
    if (P == GrantPrivilege and isField(field, "name")) return .{ .role = .privilege_name };
    if (P == GrantPrivilege and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == GrantGrantee and isField(field, "kind") and isVariant(variant, "role")) return .{ .role = .role_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "database")) return .{ .role = .database_name };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "schema")) return .{ .role = .schema_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "all_tables_in_schema")) return .{ .role = .schema_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "all_sequences_in_schema")) return .{ .role = .schema_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "all_functions_in_schema")) return .{ .role = .schema_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "all_procedures_in_schema")) return .{ .role = .schema_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "all_routines_in_schema")) return .{ .role = .schema_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "language")) return .{ .role = .language_name };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "tablespace")) return .{ .role = .tablespace_name };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "foreign_data_wrapper")) return .{ .role = .foreign_data_wrapper_name };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "foreign_server")) return .{ .role = .foreign_server_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "access_method")) return .{ .role = .access_method };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "database")) return .{ .role = .database_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "event_trigger")) return .{ .role = .trigger_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "extension")) return .{ .role = .extension_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "foreign_data_wrapper")) return .{ .role = .foreign_data_wrapper_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "language")) return .{ .role = .language_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "publication")) return .{ .role = .publication_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "role")) return .{ .role = .role_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "schema")) return .{ .role = .schema_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "server")) return .{ .role = .foreign_server_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "subscription")) return .{ .role = .subscription_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "tablespace")) return .{ .role = .tablespace_name };
    if (P == CommentNamedOnTable and isField(field, "name")) return .{ .role = .constraint_reference };
    if (P == CommentNamedOnDomain and isField(field, "name")) return .{ .role = .constraint_reference };
    if (P == ast.AlterTable.AlterConstraint and isField(field, "name")) return .{ .role = .constraint_reference };
    if (P == ast.ColumnConstraint.PrimaryKey and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == ast.ColumnConstraint.Unique and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == ast.ForeignKey.Action and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == CommentOperatorClassName and isField(field, "method")) return .{ .role = .index_method };
    if (P == CommentTransform and isField(field, "language")) return .{ .role = .language_name };
    if (P == CreateRule and isField(field, "name")) return .{ .role = .rule_definition };
    if (P == AlterRule and isField(field, "name")) return .{ .role = .rule_reference };
    if (P == AlterRule and isField(field, "rename_to")) return .{ .role = .rule_definition };
    if (P == RuleNotify and isField(field, "channel")) return .{ .role = .notify_channel };
    if (P == CreatePolicy and isField(field, "name")) return .{ .role = .policy_definition };
    if (P == AlterPolicy and isField(field, "name")) return .{ .role = .policy_reference };
    if (P == AlterPolicy and isField(field, "action") and U == AlterPolicy.Action and isVariant(variant, "rename_to")) return .{ .role = .policy_definition };
    if (P == CreateRole and isField(field, "name")) return .{ .role = .role_definition };
    if (P == AlterRole and isField(field, "name")) return .{ .role = .role_reference };
    if (P == AlterRole and isField(field, "action") and U == AlterRole.Action and isVariant(variant, "rename_to")) return .{ .role = .role_definition };
    if (P == AlterRole and isField(field, "action") and U == AlterRole.Action and isVariant(variant, "add_user")) return .{ .role = .role_reference };
    if (P == AlterRole and isField(field, "action") and U == AlterRole.Action and isVariant(variant, "drop_user")) return .{ .role = .role_reference };
    if (P == AlterRole.SetParameter and isField(field, "database")) return .{ .role = .database_name };
    if (P == AlterRole.ResetParameter and isField(field, "database")) return .{ .role = .database_name };
    if (P == RoleOptions and isField(field, "in_role")) return .{ .role = .role_reference };
    if (P == RoleOptions and isField(field, "role_members")) return .{ .role = .role_reference };
    if (P == RoleOptions and isField(field, "admin")) return .{ .role = .role_reference };
    if (P == CreateMaterializedView and isField(field, "columns")) return .{ .role = .column_definition };
    if (P == CreateMaterializedView and isField(field, "access_method")) return .{ .role = .access_method };
    if (P == CreateMaterializedView and isField(field, "tablespace")) return .{ .role = .tablespace_name };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "rename_to")) return .{ .role = .table_definition };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "set_tablespace")) return .{ .role = .tablespace_name };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "set_access_method")) return .{ .role = .access_method };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "depends_on_extension")) return .{ .role = .extension_name };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "no_depends_on_extension")) return .{ .role = .extension_name };
    if (P == AlterMaterializedView.AlterColumn and isField(field, "column")) return .{ .role = .column_reference };
    if (P == OperatorName and isField(field, "schema")) return .{ .role = .schema_reference };
    if (P == AlterOperator and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == AlterOperator and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == AlterAggregate and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .function_definition };
    if (P == AlterAggregate and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == AlterAggregate and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == AggregateOptions and isField(field, "finalfunc_modify")) return .{ .role = .storage_parameter };
    if (P == AggregateOptions and isField(field, "mfinalfunc_modify")) return .{ .role = .storage_parameter };
    if (P == AggregateOptions and isField(field, "parallel")) return .{ .role = .storage_parameter };
    if (P == Utility.Do and isField(field, "language")) return .{ .role = .language_name };
    if (P == Utility.DeclareCursor and isField(field, "name")) return .{ .role = .cursor_definition };
    if (P == Utility.Fetch and isField(field, "cursor")) return .{ .role = .cursor_reference };
    if (P == Utility.Copy.Table and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == Utility.Option and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == Utility.Option and isField(field, "value") and U == Utility.Option.Value and isVariant(variant, "columns")) return .{ .role = .column_reference };
    if (P == Utility.Notify and isField(field, "channel")) return .{ .role = .notify_channel };
    if (P == Utility.Cluster and isField(field, "index")) return .{ .role = .index_reference };
    if (P == ast.Statement.MaintenanceTable and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == Utility.SecurityLabel and isField(field, "provider")) return .{ .role = .storage_parameter };
    if (P == Utility.ImportForeignSchema and isField(field, "remote")) return .{ .role = .schema_reference };
    if (P == Utility.ImportForeignSchema and isField(field, "server")) return .{ .role = .storage_parameter };
    if (P == Utility.ImportForeignSchema and isField(field, "local")) return .{ .role = .schema_reference };
    if (P == Utility.ImportForeignSchema and isField(field, "tables")) return .{ .role = .table_reference };
    if (P == Utility and isField(field, "kind") and U == Utility.Kind and isVariant(variant, "listen")) return .{ .role = .notify_channel };
    if (P == Utility and isField(field, "kind") and U == Utility.Kind and isVariant(variant, "unlisten")) return .{ .role = .notify_channel };
    if (P == Utility and isField(field, "kind") and U == Utility.Kind and isVariant(variant, "close_cursor")) return .{ .role = .cursor_reference };

    if (P == ast.CreatePublication and isField(field, "name")) return .{ .role = .publication_name };
    if (P == ast.AlterPublication and isField(field, "name")) return .{ .role = .publication_name };
    if (P == ast.AlterPublication and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .publication_name };
    if (P == ast.AlterPublication and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if ((P == ast.CreatePublication or P == ast.AlterPublication) and isField(field, "entries") and isVariant(variant, "schema")) return .{ .role = .schema_reference };
    if (P == ast.AlterPublication and isField(field, "action") and isVariant(variant, "schema")) return .{ .role = .schema_reference };
    if (P == ast.PublicationEntry and isField(field, "schema")) return .{ .role = .schema_reference };
    if (P == ast.PublicationEntry.TableEntry and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == ast.CreateSubscription and isField(field, "name")) return .{ .role = .subscription_name };
    if (P == ast.CreateSubscription and isField(field, "publications")) return .{ .role = .publication_name };
    if (P == ast.CreateSubscription and isField(field, "source") and isVariant(variant, "server")) return .{ .role = .foreign_server_name };
    if (P == ast.AlterSubscription and isField(field, "name")) return .{ .role = .subscription_name };
    if (P == ast.AlterSubscription and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .subscription_name };
    if (P == ast.AlterSubscription and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.AlterSubscription and isField(field, "action") and isVariant(variant, "server")) return .{ .role = .foreign_server_name };
    if (P == ast.AlterSubscription.PublicationChange and isField(field, "publications")) return .{ .role = .publication_name };

    if (P == ast.CreateForeignDataWrapper and isField(field, "name")) return .{ .role = .foreign_data_wrapper_name };
    if (P == ast.AlterForeignDataWrapper and isField(field, "name")) return .{ .role = .foreign_data_wrapper_name };
    if (P == ast.AlterForeignDataWrapper and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .foreign_data_wrapper_name };
    if (P == ast.AlterForeignDataWrapper and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.CreateServer and isField(field, "name")) return .{ .role = .foreign_server_name };
    if (P == ast.CreateServer and isField(field, "fdw")) return .{ .role = .foreign_data_wrapper_name };
    if (P == ast.AlterServer and isField(field, "name")) return .{ .role = .foreign_server_name };
    if (P == ast.AlterServer and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .foreign_server_name };
    if (P == ast.AlterServer and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.CreateUserMapping and isField(field, "server")) return .{ .role = .foreign_server_name };
    if (P == ast.AlterUserMapping and isField(field, "server")) return .{ .role = .foreign_server_name };
    if (P == ast.DropUserMapping and isField(field, "server")) return .{ .role = .foreign_server_name };
    if ((P == ast.CreateUserMapping or P == ast.AlterUserMapping or P == ast.DropUserMapping) and isField(field, "role") and isVariant(variant, "role")) return .{ .role = .role_reference };
    if (P == ast.ForeignOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.CreateType.BaseOptions.GenericOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.AlterTable.FdwOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.CreateForeignTable and isField(field, "server")) return .{ .role = .foreign_server_name };
    if (P == TableConstraint and isField(field, "kind") and isVariant(variant, "not_null")) return .{ .role = .column_reference };

    if (P == ast.CollationName and isField(field, "schema")) return .{ .role = .schema_reference };
    if (P == ast.CollationName and isField(field, "name")) return .{ .role = .collation_reference };
    if (P == ast.CreateAccessMethod and isField(field, "name")) return .{ .role = .access_method };
    if (P == ast.CreateLanguage and isField(field, "name")) return .{ .role = .language_name };
    if (P == ast.AlterLanguage and isField(field, "name")) return .{ .role = .language_name };
    if (P == ast.AlterLanguage and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .language_name };
    if (P == ast.AlterLanguage and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.CreateTablespace and isField(field, "name")) return .{ .role = .tablespace_name };
    if (P == ast.CreateTablespace and isField(field, "owner")) return .{ .role = .role_reference };
    if (P == ast.AlterTablespace and isField(field, "name")) return .{ .role = .tablespace_name };
    if (P == ast.AlterTablespace and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .tablespace_name };
    if (P == ast.AlterTablespace and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.TablespaceOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if ((P == ast.AlterCollation or P == ast.AlterConversion or P == ast.AlterStatistics) and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .table_definition };
    if ((P == ast.AlterCollation or P == ast.AlterConversion or P == ast.AlterStatistics) and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if ((P == ast.AlterCollation or P == ast.AlterConversion or P == ast.AlterStatistics) and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == ast.CollationOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.AlterDatabase and isField(field, "name")) return .{ .role = .database_name };
    if (P == ast.AlterDatabase and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .database_name };
    if (P == ast.AlterDatabase and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.AlterDatabase and isField(field, "action") and isVariant(variant, "set_tablespace")) return .{ .role = .tablespace_name };
    if (P == ast.DatabaseOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.CreateDatabase and isField(field, "name")) return .{ .role = .database_name };
    if (P == ast.CreateEventTrigger and isField(field, "name")) return .{ .role = .trigger_definition };
    if (P == ast.AlterEventTrigger and isField(field, "name")) return .{ .role = .trigger_reference };
    if (P == ast.AlterEventTrigger and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .trigger_definition };
    if (P == ast.AlterEventTrigger and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.AlterExtension and isField(field, "name")) return .{ .role = .extension_name };
    if (P == ast.AlterExtension and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == ast.AlterExtension.Member and isField(field, "extra")) return .{ .role = .storage_parameter };
    if (P == ast.AlterOperatorClass and isField(field, "method")) return .{ .role = .index_method };
    if (P == ast.AlterOperatorClass and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .operator_class_definition };
    if (P == ast.AlterOperatorClass and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.AlterOperatorClass and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == ast.AlterSchema and isField(field, "name")) return .{ .role = .schema_reference };
    if (P == ast.AlterSchema and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .schema_definition };
    if (P == ast.AlterSchema and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.CreateStatistics and isField(field, "kinds")) return .{ .role = .storage_parameter };

    if (P == ast.AlterTablespace and isField(field, "action") and isVariant(variant, "reset_options")) return .{ .role = .storage_parameter };
    if (P == ast.CollationOption and isField(field, "value") and isVariant(variant, "name")) return .{ .role = .storage_parameter };
    if (P == ast.CreateEventTrigger and isField(field, "event")) return .{ .role = .storage_parameter };
    if (P == ast.CreateStatistics and isField(field, "items") and isVariant(variant, "column")) return .{ .role = .column_reference };
    if (P == ast.DatabaseOption and isField(field, "value") and isVariant(variant, "name")) return .{ .role = .storage_parameter };

    if (P == ast.TextSearchOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.AlterTextSearch and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .text_search_name };
    if (P == ast.AlterTextSearch and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.AlterTextSearch and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == ast.AlterTextSearch.Mapping and isField(field, "tokens")) return .{ .role = .storage_parameter };
    if (P == ast.CreateTransform and isField(field, "language")) return .{ .role = .language_name };
    if (P == ast.AlterTrigger and isField(field, "name")) return .{ .role = .trigger_reference };
    if (P == ast.AlterTrigger and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .trigger_definition };
    if (P == ast.AlterTrigger and isField(field, "action") and (isVariant(variant, "depends_on_extension") or isVariant(variant, "no_depends_on_extension"))) return .{ .role = .extension_name };
    if (P == ast.AlterView and isField(field, "action") and isVariant(variant, "rename_to")) return .{ .role = .table_definition };
    if (P == ast.AlterView and isField(field, "action") and isVariant(variant, "owner_to")) return .{ .role = .role_reference };
    if (P == ast.AlterView and isField(field, "action") and isVariant(variant, "set_schema")) return .{ .role = .schema_reference };
    if (P == ast.AlterView.AlterColumn and isField(field, "column")) return .{ .role = .column_reference };
    if (P == ast.AlterMaterializedView.RenameColumn and isField(field, "from")) return .{ .role = .column_reference };
    if (P == ast.AlterMaterializedView.RenameColumn and isField(field, "to")) return .{ .role = .column_definition };
    if (P == AlterMaterializedView and isField(field, "all_in_tablespace")) return .{ .role = .tablespace_name };
    if (P == AlterMaterializedView and isField(field, "owned_by")) return .{ .role = .role_reference };
    if (P == AlterMaterializedView and isField(field, "action") and isVariant(variant, "cluster_on")) return .{ .role = .index_reference };
    if (P == AlterMaterializedView.AlterColumn and isField(field, "action") and isVariant(variant, "set_storage")) return .{ .role = .storage_parameter };
    if (P == ast.AlterLargeObject and isField(field, "owner")) return .{ .role = .role_reference };
    if (P == ast.AlterDefaultPrivileges and isField(field, "for_roles")) return .{ .role = .role_reference };
    if (P == ast.AlterDefaultPrivileges and isField(field, "schemas")) return .{ .role = .schema_reference };
    if (P == ast.AlterDefaultPrivileges and isField(field, "all")) return .{ .role = .column_reference };

    if (P == Expr.Interval and isField(field, "unit")) return .{ .role = .extract_field };
    if (P == ast.MysqlSelectInto and isField(field, "kind") and isVariant(variant, "variables")) return .{ .role = .parameter };
    if (P == ast.MysqlSelectInto.Outfile and isField(field, "charset")) return .{ .role = .storage_parameter };
    if (P == TableRef and isField(field, "mysql_partitions")) return .{ .role = .storage_parameter };
    if (P == ColumnConstraint and isField(field, "kind") and isVariant(variant, "character_set")) return .{ .role = .storage_parameter };
    if (P == ColumnConstraint and isField(field, "kind") and (isVariant(variant, "key") or isVariant(variant, "unique_key"))) return .{ .role = .index_definition };
    if (P == ast.IndexDef and isField(field, "name")) return .{ .role = .index_definition };
    if (P == ast.IndexDef and isField(field, "index_type")) return .{ .role = .index_method };
    if (P == Insert and isField(field, "values_alias")) return .{ .role = .alias_definition };
    if (P == ast.MysqlOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlOption and isField(field, "value") and isVariant(variant, "name")) return .{ .role = .storage_parameter };

    if (P == ast.MysqlAccount and isField(field, "host") and isVariant(variant, "name")) return .{ .role = .role_reference };
    if (P == ast.MysqlAccount and isField(field, "user") and isVariant(variant, "name")) return .{ .role = .role_reference };
    if (P == ast.MysqlUtility and isField(field, "kind") and isVariant(variant, "use_database")) return .{ .role = .database_name };
    if (P == ast.MysqlUtility.AlterDatabase and isField(field, "name")) return .{ .role = .database_name };
    if (P == ast.MysqlUtility.CacheIndex and isField(field, "cache")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.CacheIndex.Table and isField(field, "indexes")) return .{ .role = .index_reference };
    if (P == ast.MysqlUtility.Clone.Instance and isField(field, "host")) return .{ .role = .role_reference };
    if (P == ast.MysqlUtility.Clone.Instance and isField(field, "user")) return .{ .role = .role_reference };
    if (P == ast.MysqlUtility.CreateDatabase and isField(field, "name")) return .{ .role = .database_name };
    if (P == ast.MysqlUtility.Deallocate and isField(field, "name")) return .{ .role = .prepared_reference };
    if (P == ast.MysqlUtility.Describe and isField(field, "column") and isVariant(variant, "name")) return .{ .role = .column_reference };
    if (P == ast.MysqlUtility.DropDatabase and isField(field, "name")) return .{ .role = .database_name };
    if (P == ast.MysqlUtility.Execute and isField(field, "name")) return .{ .role = .prepared_reference };
    if (P == ast.MysqlUtility.Handler.Open and isField(field, "alias")) return .{ .role = .alias_definition };
    if (P == ast.MysqlUtility.Handler.Read and isField(field, "index")) return .{ .role = .index_reference };
    if (P == ast.MysqlUtility.Install.Plugin and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.LikeWhereDb and isField(field, "database")) return .{ .role = .database_name };
    if (P == ast.MysqlUtility.LoadIndex.Table and isField(field, "indexes")) return .{ .role = .index_reference };
    if (P == ast.MysqlUtility.LockTables.Table and isField(field, "alias")) return .{ .role = .alias_definition };
    if (P == ast.MysqlUtility.Prepare and isField(field, "name")) return .{ .role = .prepared_definition };
    if (P == ast.MysqlUtility.ReplicaControl and isField(field, "threads")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.ReplicationOption and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.ReplicationOption and isField(field, "value") and isVariant(variant, "names")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.Reset and isField(field, "kind") and isVariant(variant, "persist")) return .{ .role = .configuration_parameter };
    if (P == ast.MysqlUtility.Set.Names and isField(field, "charset")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.Set.Names and isField(field, "collate")) return .{ .role = .collation_reference };
    if (P == ast.MysqlUtility.Show and isField(field, "form") and isVariant(variant, "engine_mutex")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.Show and isField(field, "form") and isVariant(variant, "engine_status")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.Show.Columns and isField(field, "database")) return .{ .role = .database_name };
    if (P == ast.MysqlUtility.Show.Profile and isField(field, "types")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.TableMaintenance.Histogram and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == ast.MysqlUtility.Uninstall and isField(field, "kind") and isVariant(variant, "plugin")) return .{ .role = .storage_parameter };

    if (P == ast.MysqlUtility.AuthFactor and isField(field, "plugin")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.Grant and isField(field, "object") and isVariant(variant, "db_star")) return .{ .role = .database_name };
    if (P == ast.MysqlUtility.Privilege and isField(field, "columns")) return .{ .role = .column_reference };
    if (P == ast.MysqlUtility.Revoke and isField(field, "object") and isVariant(variant, "db_star")) return .{ .role = .database_name };

    if (P == ast.AlterTable and isField(field, "actions") and isVariant(variant, "mysql_algorithm")) return .{ .role = .storage_parameter };
    if (P == ast.AlterTable and isField(field, "actions") and isVariant(variant, "mysql_drop_check")) return .{ .role = .constraint_reference };
    if (P == ast.AlterTable and isField(field, "actions") and isVariant(variant, "mysql_drop_foreign_key")) return .{ .role = .constraint_reference };
    if (P == ast.AlterTable and isField(field, "actions") and isVariant(variant, "mysql_drop_index")) return .{ .role = .index_reference };
    if (P == ast.AlterTable and isField(field, "actions") and isVariant(variant, "mysql_lock")) return .{ .role = .storage_parameter };
    if (P == ast.AlterTable and isField(field, "actions") and isVariant(variant, "mysql_order_by")) return .{ .role = .column_reference };
    if (P == ast.AlterTable.AddColumn and isField(field, "position") and isVariant(variant, "after")) return .{ .role = .column_reference };
    if (P == ast.AlterTable.MysqlAlterColumn and isField(field, "name")) return .{ .role = .column_reference };
    if (P == ast.AlterTable.MysqlAlterIndex and isField(field, "name")) return .{ .role = .index_reference };
    if (P == ast.AlterTable.MysqlChangeColumn and isField(field, "from")) return .{ .role = .column_reference };
    if (P == ast.AlterTable.MysqlChangeColumn and isField(field, "position") and isVariant(variant, "after")) return .{ .role = .column_reference };
    if (P == ast.AlterTable.MysqlConvertCharset and isField(field, "charset")) return .{ .role = .storage_parameter };
    if (P == ast.AlterTable.MysqlConvertCharset and isField(field, "collate")) return .{ .role = .collation_reference };
    if (P == ast.AlterTable.MysqlModifyColumn and isField(field, "position") and isVariant(variant, "after")) return .{ .role = .column_reference };
    if (P == ast.AlterTable.MysqlPartitionAction and isField(field, "names")) return .{ .role = .storage_parameter };
    if (P == ast.CreateView and isField(field, "algorithm")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.AlterView and isField(field, "algorithm")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.AlterView and isField(field, "columns")) return .{ .role = .column_definition };

    if (P == ast.MysqlUtility.CreateTrigger.Order and isField(field, "name")) return .{ .role = .trigger_reference };
    if (P == ast.MysqlUtility.CreateUdf and isField(field, "name")) return .{ .role = .function_definition };
    if (P == ast.MysqlUtility.CreateUdf and isField(field, "returns")) return .{ .role = .type_name };
    if (P == ast.MysqlUtility.EventSchedule and isField(field, "unit")) return .{ .role = .extract_field };
    if (P == ast.MysqlUtility.RoutineBody and isField(field, "kind") and isVariant(variant, "close_cursor")) return .{ .role = .cursor_reference };
    if (P == ast.MysqlUtility.RoutineBody and isField(field, "kind") and isVariant(variant, "iterate")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody and isField(field, "kind") and isVariant(variant, "leave")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody and isField(field, "kind") and isVariant(variant, "open_cursor")) return .{ .role = .cursor_reference };
    if (P == ast.MysqlUtility.RoutineBody.Block and isField(field, "label")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody.DeclareCondition and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody.DeclareCursor and isField(field, "name")) return .{ .role = .cursor_definition };
    if (P == ast.MysqlUtility.RoutineBody.DeclareHandler and isField(field, "conditions") and isVariant(variant, "name")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody.DeclareVar and isField(field, "names")) return .{ .role = .parameter_definition };
    if (P == ast.MysqlUtility.RoutineBody.Diagnostics.Assignment and isField(field, "item")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody.Fetch and isField(field, "cursor")) return .{ .role = .cursor_reference };
    if (P == ast.MysqlUtility.RoutineBody.Fetch and isField(field, "targets")) return .{ .role = .column_target };
    if (P == ast.MysqlUtility.RoutineBody.Loop and isField(field, "label")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody.Repeat and isField(field, "label")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody.Signal.Assignment and isField(field, "name")) return .{ .role = .storage_parameter };
    if (P == ast.MysqlUtility.RoutineBody.While and isField(field, "label")) return .{ .role = .storage_parameter };

    @compileError("utils: unmapped Name context (parent " ++ @typeName(P) ++ ", field " ++ (field orelse "-") ++ ", variant " ++ (variant orelse "-") ++ "); state its role in extract.nameRole");
}

const QnMapping = union(enum) { plain: Role, definition: Role, drop_name };

/// Role of a `QualifiedName` reached through (parent
/// struct, field, union variant). `definition` marks
/// qualified definition names, whose schema part is
/// emitted separately. Unmapped contexts are a
/// compile error.
fn qnRole(
    comptime P: type,
    comptime field: ?[]const u8,
    comptime U: type,
    comptime variant: ?[]const u8,
) QnMapping {
    if (P == TableRef and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == Insert and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ForeignKey and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == CreateIndex and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == CreateIndex and isField(field, "name")) return .{ .definition = .index_definition };
    if (P == CreateTable and isField(field, "name")) return .{ .definition = .table_definition };
    if (P == CreateView and isField(field, "name")) return .{ .definition = .table_definition };
    if (P == CreateVirtualTable and isField(field, "name")) return .{ .definition = .table_definition };
    if (P == CreateTrigger and isField(field, "name")) return .{ .definition = .trigger_definition };
    if (P == CreateTrigger and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == AlterTable and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == IntoTarget and isField(field, "name")) return .{ .definition = .table_definition };
    if (P == Drop and isField(field, "names")) return .drop_name;
    if (P == Drop and isField(field, "on_table")) return .{ .plain = .table_reference };
    if (P == Analyze and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == Reindex and isField(field, "name")) return .{ .plain = .index_reference };
    if (P == ConstraintKey and isField(field, "using_index")) return .{ .plain = .index_reference };
    if (P == FunctionCall and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == Execute and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == SelectItem and isField(field, "kind") and U == SelectItem.Kind and isVariant(variant, "qualified_star")) return .{ .plain = .table_reference };
    if (P == Expr and isField(field, "kind") and U == Expr.Kind and isVariant(variant, "column")) return .{ .plain = .column_reference };
    if (P == Expr and isField(field, "kind") and U == Expr.Kind and isVariant(variant, "row_star")) return .{ .plain = .table_reference };
    if (P == TableSample and isField(field, "method")) return .{ .plain = .tablesample_method };
    if (P == In and isField(field, "source") and U == InSource and isVariant(variant, "table")) return .{ .plain = .table_reference };
    if (P == IndexedColumn and isField(field, "opclass")) return .{ .plain = .opclass_reference };
    if (P == CreateTable and isField(field, "inherits")) return .{ .plain = .table_reference };
    if (P == CreateTable.LikeSource and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == PartitionOf and isField(field, "parent")) return .{ .plain = .table_reference };
    if (P == OfType and isField(field, "type_name")) return .{ .plain = .type_name };
    if (P == StorageParam and isField(field, "name")) return .{ .plain = .storage_parameter };
    if (P == SequenceOptions and isField(field, "sequence_name")) return .{ .plain = .sequence_name };
    if (P == SequenceOptions and isField(field, "owned_by") and U == SequenceOptions.OwnedBy and isVariant(variant, "column")) return .{ .plain = .column_reference };
    if (P == AttachPartition and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == DetachPartition and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == CreateFunction and isField(field, "name")) return .{ .definition = .function_definition };
    if (P == FunctionOptions and isField(field, "support")) return .{ .plain = .function_reference };
    if (P == SetClause and isField(field, "name")) return .{ .plain = .configuration_parameter };
    if (P == CreateType and isField(field, "name")) return .{ .definition = .type_definition };
    if (P == CreateDomain and isField(field, "name")) return .{ .definition = .type_definition };
    if (P == RangeOptions and isField(field, "subtype_opclass")) return .{ .plain = .opclass_reference };
    if (P == RangeOptions and isField(field, "canonical")) return .{ .plain = .function_reference };
    if (P == RangeOptions and isField(field, "subtype_diff")) return .{ .plain = .function_reference };
    if (P == RangeOptions and isField(field, "multirange_type_name")) return .{ .plain = .type_name };
    if (P == BaseOptions) return .{ .plain = .function_reference };
    if (P == CreateSequence and isField(field, "name")) return .{ .definition = .sequence_definition };
    if (P == CreateOperatorClass and isField(field, "name")) return .{ .definition = .operator_class_definition };
    if (P == CreateOperatorFamily and isField(field, "name")) return .{ .definition = .operator_class_definition };
    if (P == OperatorFunction and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == OperatorElement and isField(field, "purpose") and U == OperatorPurpose and isVariant(variant, "order_by")) return .{ .plain = .operator_class_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "reset_storage_params")) return .{ .plain = .storage_parameter };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "inherit")) return .{ .plain = .table_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "no_inherit")) return .{ .plain = .table_reference };
    if (P == AlterTable and isField(field, "actions") and U == AlterAction and isVariant(variant, "of_type")) return .{ .plain = .type_name };
    if (P == AlterIndex and isField(field, "name")) return .{ .plain = .index_reference };
    if (P == AlterIndex and isField(field, "action") and isVariant(variant, "attach_partition")) return .{ .plain = .table_reference };
    if (P == AlterIndex and isField(field, "action") and isVariant(variant, "reset_storage_params")) return .{ .plain = .storage_parameter };
    if (P == AlterColumn and isField(field, "action") and isVariant(variant, "reset_options")) return .{ .plain = .storage_parameter };
    if (P == AlterIndexColumn and isField(field, "action") and isVariant(variant, "reset_options")) return .{ .plain = .storage_parameter };
    if (P == AlterSequence and isField(field, "name")) return .{ .plain = .sequence_name };
    if (P == AlterType and isField(field, "name")) return .{ .plain = .type_name };
    if (P == AlterDomain and isField(field, "name")) return .{ .plain = .type_name };
    if (P == AlterFunction.Reset and isField(field, "parameter")) return .{ .plain = .configuration_parameter };
    if (P == AlterFunction.Options and isField(field, "resets") and isVariant(variant, "parameter")) return .{ .plain = .configuration_parameter };
    if (P == Drop.FunctionSignature and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == Drop.AggregateSignature and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == SetStmt.Constraints and isField(field, "names")) return .{ .plain = .constraint_reference };
    if (P == ShowStmt and isField(field, "kind") and U == ShowStmt.Kind and isVariant(variant, "parameter")) return .{ .plain = .configuration_parameter };
    if (P == ResetStmt and isField(field, "kind") and U == ResetStmt.Kind and isVariant(variant, "parameter")) return .{ .plain = .configuration_parameter };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "table")) return .{ .plain = .table_reference };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "sequence")) return .{ .plain = .sequence_name };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "domain")) return .{ .plain = .type_name };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "type")) return .{ .plain = .type_name };
    if (P == Grant.Privileges and isField(field, "target") and U == Grant.Target and isVariant(variant, "parameter")) return .{ .plain = .configuration_parameter };
    if (P == GrantFunctionSignature and isField(field, "name")) return .{ .plain = .function_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "collation")) return .{ .plain = .collation_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "column")) return .{ .plain = .column_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "conversion")) return .{ .plain = .conversion_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "domain")) return .{ .plain = .type_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "foreign_table")) return .{ .plain = .table_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "index")) return .{ .plain = .index_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "materialized_view")) return .{ .plain = .table_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "sequence")) return .{ .plain = .sequence_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "statistics")) return .{ .plain = .statistics_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "table")) return .{ .plain = .table_reference };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "text_search_configuration")) return .{ .plain = .text_search_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "text_search_dictionary")) return .{ .plain = .text_search_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "text_search_parser")) return .{ .plain = .text_search_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "text_search_template")) return .{ .plain = .text_search_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "type")) return .{ .plain = .type_name };
    if ((P == Comment or P == Utility.SecurityLabel) and isField(field, "target") and U == Comment.Target and isVariant(variant, "view")) return .{ .plain = .table_reference };
    if (P == CommentNamedOnTable and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == CommentNamedOnDomain and isField(field, "domain")) return .{ .plain = .type_name };
    if (P == CommentOperatorClassName and isField(field, "name")) return .{ .plain = .operator_class_reference };
    if (P == CreateRule and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == AlterRule and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == CreatePolicy and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == AlterPolicy and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == AlterRole.ResetParameter and isField(field, "parameter")) return .{ .plain = .configuration_parameter };
    if (P == CreateMaterializedView and isField(field, "name")) return .{ .definition = .table_definition };
    if (P == AlterMaterializedView and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == RefreshMaterializedView and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == CreateOperator and isField(field, "function")) return .{ .plain = .function_reference };
    if (P == CreateOperator and isField(field, "restrict")) return .{ .plain = .function_reference };
    if (P == CreateOperator and isField(field, "join")) return .{ .plain = .function_reference };
    if (P == CreateAggregate and isField(field, "name")) return .{ .definition = .function_definition };
    if (P == AggregateOptions and isField(field, "sfunc")) return .{ .plain = .function_reference };
    if (P == AggregateOptions and isField(field, "finalfunc")) return .{ .plain = .function_reference };
    if (P == AggregateOptions and isField(field, "combinefunc")) return .{ .plain = .function_reference };
    if (P == AggregateOptions and isField(field, "serialfunc")) return .{ .plain = .function_reference };
    if (P == AggregateOptions and isField(field, "deserialfunc")) return .{ .plain = .function_reference };
    if (P == AggregateOptions and isField(field, "msfunc")) return .{ .plain = .function_reference };
    if (P == AggregateOptions and isField(field, "minvfunc")) return .{ .plain = .function_reference };
    if (P == AggregateOptions and isField(field, "mfinalfunc")) return .{ .plain = .function_reference };
    if (P == AlterMaterializedView and isField(field, "action") and U == AlterMaterializedView.Action and isVariant(variant, "reset_storage_params")) return .{ .plain = .storage_parameter };
    if (P == AlterMaterializedView.AlterColumn and isField(field, "action") and isVariant(variant, "reset_options")) return .{ .plain = .storage_parameter };
    if (P == Utility.Call and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == Utility.Copy.Table and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == Utility.Cluster and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.Statement.MaintenanceTable and isField(field, "name")) return .{ .plain = .table_reference };

    if (P == ast.PublicationEntry.TableEntry and isField(field, "name")) return .{ .plain = .table_reference };

    if ((P == ast.CreateForeignDataWrapper or P == ast.AlterForeignDataWrapper.Clauses) and isVariant(variant, "function")) return .{ .plain = .function_reference };

    if (P == ast.AlterConversion and isField(field, "name")) return .{ .plain = .conversion_name };
    if (P == ast.AlterDatabase and isField(field, "action") and isVariant(variant, "reset_parameter")) return .{ .plain = .configuration_parameter };
    if (P == ast.AlterExtension.Member and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == ast.AlterOperatorClass and isField(field, "name")) return .{ .plain = .operator_class_reference };
    if (P == ast.AlterOperatorClass.Member and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == ast.AlterStatistics and isField(field, "name")) return .{ .plain = .statistics_name };
    if (P == ast.AlterSystem and isField(field, "action") and isVariant(variant, "reset_parameter")) return .{ .plain = .configuration_parameter };
    if (P == ast.CreateAccessMethod and isField(field, "handler")) return .{ .plain = .function_reference };
    if (P == ast.CreateCollation and isField(field, "name")) return .{ .definition = .collation_reference };
    if (P == ast.CreateConversion and isField(field, "function")) return .{ .plain = .function_reference };
    if (P == ast.CreateConversion and isField(field, "name")) return .{ .definition = .conversion_name };
    if (P == ast.CreateEventTrigger and isField(field, "function")) return .{ .plain = .function_reference };
    if (P == ast.CreateLanguage and isField(field, "handler")) return .{ .plain = .function_reference };
    if (P == ast.CreateLanguage and isField(field, "inline_handler")) return .{ .plain = .function_reference };
    if (P == ast.CreateLanguage and isField(field, "validator")) return .{ .plain = .function_reference };
    if (P == ast.CreateStatistics and isField(field, "name")) return .{ .definition = .statistics_name };
    if (P == ast.CreateStatistics and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.AlterCollation and isField(field, "name")) return .{ .plain = .collation_reference };

    if (P == ast.CreateTextSearch and isField(field, "name")) return .{ .definition = .text_search_name };
    if (P == ast.AlterTextSearch and isField(field, "name")) return .{ .plain = .text_search_name };
    if (P == ast.TextSearchOption and isField(field, "value") and isVariant(variant, "name")) return .{ .plain = .text_search_name };
    if (P == ast.AlterTextSearch.Mapping and isField(field, "dictionaries")) return .{ .plain = .text_search_name };
    if (P == ast.AlterTextSearch.Mapping and isField(field, "replace_from")) return .{ .plain = .text_search_name };
    if (P == ast.AlterTrigger and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.AlterView and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == ast.AlterView and isField(field, "action") and isVariant(variant, "reset_storage_params")) return .{ .plain = .storage_parameter };

    if (P == Expr.Variable and isField(field, "name")) return .{ .plain = .parameter };
    if (P == CreateTable and isField(field, "mysql_like")) return .{ .plain = .table_reference };
    if (P == ast.Delete and isField(field, "targets")) return .{ .plain = .table_reference };

    if (P == ast.MysqlUtility.CacheIndex.Table and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Call and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.Checksum and isField(field, "tables")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Describe and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Flush.Tables and isField(field, "names")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Handler and isField(field, "action") and isVariant(variant, "close")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Handler.Open and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Handler.Read and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.LoadIndex.Table and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.LockTables.Table and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.RenameTable.Pair and isField(field, "from")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.RenameTable.Pair and isField(field, "to")) return .{ .definition = .table_definition };
    if (P == ast.MysqlUtility.Set.Variable and isField(field, "name")) return .{ .plain = .configuration_parameter };
    if (P == ast.MysqlUtility.Show and isField(field, "form") and isVariant(variant, "function_code")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.Show and isField(field, "form") and isVariant(variant, "procedure_code")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.Show.Columns and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Show.Create and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.TableMaintenance and isField(field, "tables")) return .{ .plain = .table_reference };

    if (P == ast.MysqlUtility.Grant and isField(field, "object") and isVariant(variant, "function")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.Grant and isField(field, "object") and isVariant(variant, "name")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Grant and isField(field, "object") and isVariant(variant, "procedure")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.Grant and isField(field, "object") and isVariant(variant, "table")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Revoke and isField(field, "object") and isVariant(variant, "function")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.Revoke and isField(field, "object") and isVariant(variant, "name")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.Revoke and isField(field, "object") and isVariant(variant, "procedure")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.Revoke and isField(field, "object") and isVariant(variant, "table")) return .{ .plain = .table_reference };

    if (P == ast.AlterTable and isField(field, "actions") and isVariant(variant, "mysql_rename_to")) return .{ .definition = .table_definition };
    if (P == ast.AlterTable.MysqlPartitionAction and isField(field, "table")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.AlterView and isField(field, "name")) return .{ .plain = .table_reference };

    if (P == ast.MysqlUtility.AlterEvent and isField(field, "name")) return .{ .plain = .table_reference };
    if (P == ast.MysqlUtility.AlterEvent and isField(field, "rename_to")) return .{ .definition = .table_definition };
    if (P == ast.MysqlUtility.AlterRoutine and isField(field, "name")) return .{ .plain = .function_reference };
    if (P == ast.MysqlUtility.CreateEvent and isField(field, "name")) return .{ .definition = .table_definition };
    if (P == ast.MysqlUtility.CreateRoutine and isField(field, "name")) return .{ .definition = .function_definition };
    if (P == ast.MysqlUtility.CreateTrigger and isField(field, "name")) return .{ .definition = .trigger_definition };
    if (P == ast.MysqlUtility.CreateTrigger and isField(field, "table")) return .{ .plain = .table_reference };

    @compileError("utils: unmapped QualifiedName context (parent " ++ @typeName(P) ++ ", field " ++ (field orelse "-") ++ ", variant " ++ (variant orelse "-") ++ "); state its role in extract.qnRole");
}
