//! Regression tests, one file per bug under
//! tests/regressions/. Each file's header names the bug,
//! the failing behavior, and the fix.

comptime {
    _ = @import("regressions/001_InternerOomLeak.zig");
}
comptime {
    _ = @import("regressions/002_ComptimeParseSpeculation.zig");
}
comptime {
    _ = @import("regressions/003_AggregateInScalarArgument.zig");
}
