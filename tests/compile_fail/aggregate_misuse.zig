// Compile-fail: a checked query with an aggregate in
// WHERE must fail compilation, as SQLite prepare
// rejects it. (Runtime typing, by contrast, is
// accepted: comparing a text column with an integer
// literal is not a compile error.)
// Expected stderr substring: aggregate function not allowed here
const sqlforge = @import("sqlforge");

const People = sqlforge.schema.comptimeSchema(
    "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);",
);

const Bad = People.check("SELECT name FROM people WHERE count(*) > 1");

pub fn main() void {
    _ = Bad.sql;
}
