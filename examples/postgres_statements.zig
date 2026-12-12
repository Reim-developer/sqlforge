//! PostgreSQL statement forms in schema checking:
//! derive tables, a role, a policy, and a prepared
//! statement from DDL, then check MERGE, GRANT, SET,
//! and EXECUTE statements against them.
//!
//! Expected output:
//!   ok: MERGE INTO accounts USING staging ON accounts.id = staging.id WHEN MATCHED THEN UPDATE SET balance = staging.balance WHEN NOT MATCHED THEN INSERT VALUES (staging.id, staging.balance) RETURNING merge_action(), old.balance, new.balance
//!   ok: GRANT SELECT (id) ON accounts TO app_reader
//!   failed: GRANT SELECT ON accounts TO nosuchrole
//!   failed: SET bogus_param_xyz = 1
//!   ok: EXECUTE by_id (1)

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const ddl =
    \\CREATE TABLE accounts (id int PRIMARY KEY, balance numeric NOT NULL);
    \\CREATE TABLE staging (id int, balance numeric);
    \\CREATE ROLE app_reader WITH LOGIN;
    \\CREATE POLICY own_rows ON accounts USING (balance > 0);
    \\PREPARE by_id (int) AS SELECT id FROM accounts WHERE id = $1;
;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    var s = try schema.fromDdl(alloc, ddl, schema.postgres);
    defer s.deinit();

    const statements = [_][]const u8{
        "MERGE INTO accounts USING staging ON accounts.id = staging.id WHEN MATCHED THEN UPDATE SET balance = staging.balance WHEN NOT MATCHED THEN INSERT VALUES (staging.id, staging.balance) RETURNING merge_action(), old.balance, new.balance",
        "GRANT SELECT (id) ON accounts TO app_reader",
        "GRANT SELECT ON accounts TO nosuchrole",
        "SET bogus_param_xyz = 1",
        "EXECUTE by_id (1)",
    };
    for (statements) |sql| {
        var report = try schema.check(alloc, &s, sql, .{});
        defer report.deinit();
        const verdict: []const u8 = if (report.status == .failed)
            "failed"
        else
            "ok";
        try w.print("{s}: {s}\n", .{ verdict, sql });
    }
    try w.flush();
}
