// Compile-fail: a checked query naming an unknown
// column must fail with the checker diagnostic.
// Expected stderr substring: no such column
const sqlforge = @import("sqlforge");

const People = sqlforge.schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);",
);

const Bad = People.check("SELECT nme FROM people");

pub fn main() void {
    _ = Bad.sql;
}
