//! PostgreSQL catalog objects: parse access
//! method, language, collation, conversion,
//! database, event trigger, statistics, and
//! tablespace statements in PostgreSQL mode
//! and print the canonical form.
//!
//! Expected output:
//!   CREATE ACCESS METHOD my_am TYPE INDEX HANDLER bthandler;
//!   CREATE TRUSTED LANGUAGE my_lang HANDLER plpgsql_call_handler;
//!   CREATE COLLATION my_coll (LOCALE = 'C');
//!   CREATE DEFAULT CONVERSION my_conv FOR 'UTF8' TO 'LATIN1' FROM utf8_to_iso8859_1;
//!   ALTER DATABASE my_db WITH CONNECTION LIMIT 5;
//!   CREATE EVENT TRIGGER my_et ON ddl_command_end EXECUTE FUNCTION my_fn();
//!   CREATE STATISTICS my_stat (ndistinct) ON a, b FROM my_table;
//!   ALTER TABLESPACE my_ts SET (seq_page_cost = 0.5);
//!   ALTER EXTENSION plpgsql UPDATE;
//!   ALTER SCHEMA my_schema RENAME TO my_schema2;

const std = @import("std");
const sqlforge = @import("sqlforge");

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var out_buf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const source =
        "CREATE ACCESS METHOD my_am TYPE INDEX HANDLER bthandler;" ++
        "CREATE TRUSTED LANGUAGE my_lang HANDLER plpgsql_call_handler;" ++
        "CREATE COLLATION my_coll (LOCALE = 'C');" ++
        "CREATE DEFAULT CONVERSION my_conv FOR 'UTF8' TO 'LATIN1' " ++
        "FROM utf8_to_iso8859_1;" ++
        "ALTER DATABASE my_db WITH CONNECTION LIMIT 5;" ++
        "CREATE EVENT TRIGGER my_et ON ddl_command_end " ++
        "EXECUTE FUNCTION my_fn();" ++
        "CREATE STATISTICS my_stat (ndistinct) ON a, b FROM my_table;" ++
        "ALTER TABLESPACE my_ts SET (seq_page_cost = 0.5);" ++
        "ALTER EXTENSION plpgsql UPDATE;" ++
        "ALTER SCHEMA my_schema RENAME TO my_schema2;";
    var parsed = try sqlforge.parse(alloc, source, .postgres);
    defer parsed.deinit();

    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    try w.writeAll(printed);
    try w.flush();
}
