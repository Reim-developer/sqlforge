// Compile-fail: malformed DDL in comptimeSchema
// must fail with the positioned parse diagnostic.
// Expected stderr substring: DDL parse error
const sqlforge = @import("sqlforge");

const Broken = sqlforge.schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY,",
);

pub fn main() void {
    _ = Broken.schema;
}
