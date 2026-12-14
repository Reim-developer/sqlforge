//! Typed SQL abstract syntax tree.
//!
//! Every node carries a source span. Names and literal values are
//! stored decoded (quotes and escapes resolved) in arena-owned
//! memory. Name resolution and type checking belong to a later
//! layer; the AST records syntax only.

const std = @import("std");
const span_mod = @import("span");
const interner_mod = @import("interner");
const mem = @import("mem");
const SmallVector = mem.SmallVector;
pub const Span = span_mod.Span;
pub const InternedId = interner_mod.InternedId;
pub const walk = @import("walk.zig");

/// An identifier. The decoded text (quotes removed, escapes
/// resolved, case preserved) lives in the parse's interner;
/// resolve it with `Interner.str(name.id)`.
pub const Name = struct {
    span: Span,
    id: InternedId,
};

/// A dotted name such as `t.col` or `schema.t.col`.
pub const QualifiedName = struct {
    span: Span,
    parts: SmallVector(Name, 2),

    /// The final component.
    pub fn last(qn: QualifiedName) Name {
        return qn.parts.constItems()[qn.parts.len - 1];
    }
};

/// A collation name, optionally schema-qualified
/// (PostgreSQL `COLLATE schema.name`).
pub const CollationName = struct {
    schema: ?Name = null,
    name: Name,
};

const expr_mod = @import("expr.zig");
const query_mod = @import("query.zig");
const stmt_mod = @import("stmt.zig");
pub const Literal = expr_mod.Literal;
pub const Parameter = expr_mod.Parameter;
pub const BinaryOp = expr_mod.BinaryOp;
pub const bp = expr_mod.bp;
pub const UnaryOp = expr_mod.UnaryOp;
pub const Expr = expr_mod.Expr;
pub const FunctionCall = expr_mod.FunctionCall;
pub const JsonExpr = expr_mod.JsonExpr;
pub const XmlExpr = expr_mod.XmlExpr;
pub const IsJson = expr_mod.IsJson;
pub const Window = expr_mod.Window;
pub const WindowDef = expr_mod.WindowDef;
pub const OrderItem = expr_mod.OrderItem;
pub const Limit = expr_mod.Limit;
pub const With = query_mod.With;
pub const Cte = query_mod.Cte;
pub const Query = query_mod.Query;
pub const QueryBody = query_mod.QueryBody;
pub const SelectCore = query_mod.SelectCore;
pub const GroupItem = query_mod.GroupItem;
pub const SelectItem = query_mod.SelectItem;
pub const TableAlias = query_mod.TableAlias;
pub const TableExpr = query_mod.TableExpr;
pub const SearchClause = query_mod.SearchClause;
pub const CycleClause = query_mod.CycleClause;
pub const LockingClause = query_mod.LockingClause;
pub const TableSample = query_mod.TableSample;
pub const JsonTable = query_mod.JsonTable;
pub const XmlTable = query_mod.XmlTable;
pub const TypeName = stmt_mod.TypeName;
pub const MysqlOption = stmt_mod.MysqlOption;
pub const MysqlAccount = stmt_mod.MysqlAccount;
pub const MysqlSqlSecurity = stmt_mod.MysqlSqlSecurity;
pub const MysqlCheckOption = stmt_mod.MysqlCheckOption;
pub const MysqlUtility = stmt_mod.MysqlUtility;
pub const IndexDef = stmt_mod.IndexDef;
pub const MysqlSelectOptions = query_mod.MysqlSelectOptions;
pub const MysqlSelectInto = query_mod.MysqlSelectInto;
pub const ConflictAlgo = stmt_mod.ConflictAlgo;
pub const IndexedColumn = stmt_mod.IndexedColumn;
pub const ForeignKey = stmt_mod.ForeignKey;
pub const ColumnConstraint = stmt_mod.ColumnConstraint;
pub const ColumnDef = stmt_mod.ColumnDef;
pub const TableConstraint = stmt_mod.TableConstraint;
pub const SequenceOptions = stmt_mod.SequenceOptions;
pub const PartitionSpec = stmt_mod.PartitionSpec;
pub const PartitionBound = stmt_mod.PartitionBound;
pub const PartitionBoundItem = stmt_mod.PartitionBoundItem;
pub const PartitionColumn = stmt_mod.PartitionColumn;
pub const PartitionOf = stmt_mod.PartitionOf;
pub const StorageParam = stmt_mod.StorageParam;
pub const CreateTable = stmt_mod.CreateTable;
pub const CreateIndex = stmt_mod.CreateIndex;
pub const CreateView = stmt_mod.CreateView;
pub const CreateVirtualTable = stmt_mod.CreateVirtualTable;
pub const CreateTrigger = stmt_mod.CreateTrigger;
pub const FunctionArg = stmt_mod.FunctionArg;
pub const FunctionReturns = stmt_mod.FunctionReturns;
pub const FunctionOptions = stmt_mod.FunctionOptions;
pub const CreateFunction = stmt_mod.CreateFunction;
pub const CreateType = stmt_mod.CreateType;
pub const CreateDomain = stmt_mod.CreateDomain;
pub const CreateSchema = stmt_mod.CreateSchema;
pub const CreateSequence = stmt_mod.CreateSequence;
pub const CreateExtension = stmt_mod.CreateExtension;
pub const OperatorName = stmt_mod.OperatorName;
pub const CreateOperatorClass = stmt_mod.CreateOperatorClass;
pub const CreateOperatorFamily = stmt_mod.CreateOperatorFamily;
pub const Drop = stmt_mod.Drop;
pub const AlterTable = stmt_mod.AlterTable;
pub const AlterIndex = stmt_mod.AlterIndex;
pub const AlterSequence = stmt_mod.AlterSequence;
pub const AlterType = stmt_mod.AlterType;
pub const AlterDomain = stmt_mod.AlterDomain;
pub const AlterFunction = stmt_mod.AlterFunction;
pub const Insert = stmt_mod.Insert;
pub const InsertTarget = stmt_mod.InsertTarget;
pub const OfType = stmt_mod.OfType;
pub const Assignment = stmt_mod.Assignment;
pub const Returning = stmt_mod.Returning;
pub const Update = stmt_mod.Update;
pub const Delete = stmt_mod.Delete;
pub const Merge = stmt_mod.Merge;
pub const SetStmt = stmt_mod.SetStmt;
pub const ShowStmt = stmt_mod.ShowStmt;
pub const ResetStmt = stmt_mod.ResetStmt;
pub const Truncate = stmt_mod.Truncate;
pub const Prepare = stmt_mod.Prepare;
pub const ExecuteStmt = stmt_mod.ExecuteStmt;
pub const Deallocate = stmt_mod.Deallocate;
pub const Grant = stmt_mod.Grant;
pub const Comment = stmt_mod.Comment;
pub const CreateRule = stmt_mod.CreateRule;
pub const AlterRule = stmt_mod.AlterRule;
pub const CreatePolicy = stmt_mod.CreatePolicy;
pub const AlterPolicy = stmt_mod.AlterPolicy;
pub const RoleOptions = stmt_mod.RoleOptions;
pub const CreateRole = stmt_mod.CreateRole;
pub const AlterRole = stmt_mod.AlterRole;
pub const CreateMaterializedView = stmt_mod.CreateMaterializedView;
pub const AlterMaterializedView = stmt_mod.AlterMaterializedView;
pub const RefreshMaterializedView = stmt_mod.RefreshMaterializedView;
pub const CreateCast = stmt_mod.CreateCast;
pub const CreateOperator = stmt_mod.CreateOperator;
pub const AlterOperator = stmt_mod.AlterOperator;
pub const CreateAggregate = stmt_mod.CreateAggregate;
pub const AlterAggregate = stmt_mod.AlterAggregate;
pub const PublicationEntry = stmt_mod.PublicationEntry;
pub const CreatePublication = stmt_mod.CreatePublication;
pub const AlterPublication = stmt_mod.AlterPublication;
pub const CreateSubscription = stmt_mod.CreateSubscription;
pub const AlterSubscription = stmt_mod.AlterSubscription;
pub const ForeignOption = stmt_mod.ForeignOption;
pub const ForeignFunctionClause = stmt_mod.ForeignFunctionClause;
pub const CreateForeignDataWrapper = stmt_mod.CreateForeignDataWrapper;
pub const AlterForeignDataWrapper = stmt_mod.AlterForeignDataWrapper;
pub const CreateServer = stmt_mod.CreateServer;
pub const AlterServer = stmt_mod.AlterServer;
pub const UserMappingRole = stmt_mod.UserMappingRole;
pub const CreateUserMapping = stmt_mod.CreateUserMapping;
pub const AlterUserMapping = stmt_mod.AlterUserMapping;
pub const DropUserMapping = stmt_mod.DropUserMapping;
pub const CreateForeignTable = stmt_mod.CreateForeignTable;
pub const CreateAccessMethod = stmt_mod.CreateAccessMethod;
pub const CreateLanguage = stmt_mod.CreateLanguage;
pub const AlterLanguage = stmt_mod.AlterLanguage;
pub const TablespaceOption = stmt_mod.TablespaceOption;
pub const CreateTablespace = stmt_mod.CreateTablespace;
pub const AlterTablespace = stmt_mod.AlterTablespace;
pub const CollationOption = stmt_mod.CollationOption;
pub const CreateCollation = stmt_mod.CreateCollation;
pub const AlterCollation = stmt_mod.AlterCollation;
pub const CreateConversion = stmt_mod.CreateConversion;
pub const AlterConversion = stmt_mod.AlterConversion;
pub const DatabaseOption = stmt_mod.DatabaseOption;
pub const CreateDatabase = stmt_mod.CreateDatabase;
pub const AlterDatabase = stmt_mod.AlterDatabase;
pub const AlterSystem = stmt_mod.AlterSystem;
pub const CreateEventTrigger = stmt_mod.CreateEventTrigger;
pub const AlterEventTrigger = stmt_mod.AlterEventTrigger;
pub const CreateStatistics = stmt_mod.CreateStatistics;
pub const AlterStatistics = stmt_mod.AlterStatistics;
pub const AlterExtension = stmt_mod.AlterExtension;
pub const AlterOperatorClass = stmt_mod.AlterOperatorClass;
pub const AlterSchema = stmt_mod.AlterSchema;
pub const TextSearchKind = stmt_mod.TextSearchKind;
pub const TextSearchOption = stmt_mod.TextSearchOption;
pub const CreateTextSearch = stmt_mod.CreateTextSearch;
pub const AlterTextSearch = stmt_mod.AlterTextSearch;
pub const CreateTransform = stmt_mod.CreateTransform;
pub const AlterTrigger = stmt_mod.AlterTrigger;
pub const AlterView = stmt_mod.AlterView;
pub const AlterLargeObject = stmt_mod.AlterLargeObject;
pub const AlterDefaultPrivileges = stmt_mod.AlterDefaultPrivileges;
pub const Utility = stmt_mod.Utility;
pub const Begin = stmt_mod.Begin;
pub const Commit = stmt_mod.Commit;
pub const Rollback = stmt_mod.Rollback;
pub const Explain = stmt_mod.Explain;
pub const Pragma = stmt_mod.Pragma;
pub const Statement = stmt_mod.Statement;

const eql_mod = @import("eql.zig");
pub const eql = eql_mod.eql;
pub const eqlStatement = eql_mod.eqlStatement;
pub const eqlExpr = eql_mod.eqlExpr;

test {
    _ = walk;
    _ = eql_mod;
    _ = expr_mod;
    _ = query_mod;
    _ = stmt_mod;
}
