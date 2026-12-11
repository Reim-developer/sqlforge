// Compile-fail: a checked query comparing a text
// column with an integer literal must fail with
// the type diagnostic.
// Expected stderr substring: cannot compare
const sqlforge = @import("sqlforge");

const People = sqlforge.schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);",
);

const Bad = People.check("SELECT name FROM people WHERE name = 42");

pub fn main() void {
    _ = Bad.sql;
}
