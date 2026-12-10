//! Regression tests, one file per bug under
//! tests/regressions/. Each file's header names the bug,
//! the failing behavior, and the fix.

comptime {
    _ = @import("regressions/001_InternerOomLeak.zig");
    _ = @import("regressions/002_ComptimeParseSpeculation.zig");
    _ = @import("regressions/003_AggregateInScalarArgument.zig");
    _ = @import("regressions/004_LegacyTriggerTiming.zig");
    _ = @import("regressions/005_NotNullPostfix.zig");
    _ = @import("regressions/006_ChainedUnary.zig");
    _ = @import("regressions/007_DistinctEmptyArgs.zig");
    _ = @import("regressions/008_CollatePostfix.zig");
    _ = @import("regressions/009_FkNotNullAfterReferences.zig");
    _ = @import("regressions/010_GeneratedShortForm.zig");
    _ = @import("regressions/011_BetweenOperandPrecedence.zig");
    _ = @import("regressions/012_SubqueryRowElement.zig");
    _ = @import("regressions/013_OperatorRunBoundaries.zig");
    _ = @import("regressions/014_AssignmentSubqueryExpr.zig");
    _ = @import("regressions/015_KeywordFallback.zig");
    _ = @import("regressions/016_TableCommand.zig");
    _ = @import("regressions/017_FrameBounds.zig");
    _ = @import("regressions/018_ColumnDefaults.zig");
    _ = @import("regressions/019_TriggerBodyRestrictions.zig");
    _ = @import("regressions/020_InsertOnConflict.zig");
    _ = @import("regressions/021_AtParameterOperatorRun.zig");
    _ = @import("regressions/022_CastOperatorAfterInfix.zig");
    _ = @import("regressions/023_AbsUnaryPrint.zig");
    _ = @import("regressions/024_SignedLiteralDefault.zig");
    _ = @import("regressions/025_TableOptionCommas.zig");
    _ = @import("regressions/026_ReplaceInto.zig");
    _ = @import("regressions/027_ValuesSetOpSource.zig");
    _ = @import("regressions/028_CommentOperatorRun.zig");
    _ = @import("regressions/029_TypenameJoinKeywords.zig");
    _ = @import("regressions/030_PragmaNames.zig");
    _ = @import("regressions/031_NestedExplain.zig");
    _ = @import("regressions/032_UpsertJoinConstraint.zig");
    _ = @import("regressions/033_StringNames.zig");
    _ = @import("regressions/034_GeneratedPosition.zig");
    _ = @import("regressions/035_TriggerBodySemicolons.zig");
    _ = @import("regressions/036_AliasColumnListTarget.zig");
    _ = @import("regressions/037_BareWordDefault.zig");
    _ = @import("regressions/038_GeneratedAlwaysConstraint.zig");
    _ = @import("regressions/039_CommaJoinConstraint.zig");
    _ = @import("regressions/040_BareGroupItems.zig");
    _ = @import("regressions/041_IndexedOpclassForm.zig");
    _ = @import("regressions/042_DoubleGenerated.zig");
    _ = @import("regressions/043_WindowsStackDepth.zig");
    _ = @import("regressions/044_ReplaceOnConflict.zig");
    _ = @import("regressions/045_VacuumIntoExpr.zig");
    _ = @import("regressions/046_StringLiteralNames.zig");
    _ = @import("regressions/047_ExplainAnalyze.zig");
    _ = @import("regressions/048_DeferrableConstraint.zig");
    _ = @import("regressions/049_FrameBoundOrder.zig");
    _ = @import("regressions/050_ParenDefaultAssignment.zig");
    _ = @import("regressions/051_GeneratedOnlyTable.zig");
    _ = @import("regressions/052_CreateVirtualTable.zig");
    _ = @import("regressions/053_WindowDefParens.zig");
}
