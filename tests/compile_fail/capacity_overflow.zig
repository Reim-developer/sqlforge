// Compile-fail: comptime derivation over a hostile
// DDL volume must fail with a clean limit error,
// never hang or crash the compiler.
// Expected stderr substring: exceeded
const sqlforge = @import("sqlforge");

const huge_ddl: []const u8 = blk: {
    var text: []const u8 = "";
    for (0..20000) |_| {
        text = text ++ "CREATE TABLE t (a INTEGER, b TEXT, c REAL, d BLOB);\n";
    }
    break :blk text;
};

const Huge = sqlforge.schema.comptimeSchema(huge_ddl);

pub fn main() void {
    _ = Huge.schema;
}
