//! Regression 214: MySQL stored programs did not
//! parse; CREATE PROCEDURE was the last hand-picked
//! known gap. The stored-program group implements
//! procedures, functions, triggers, and events
//! with compound bodies.

const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

fn roundTrip(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .mysql);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .mysql);
    defer reparsed.deinit();
    try testing.expect(parsed.eqlStatement(
        &parsed.statements[0],
        &reparsed,
        &reparsed.statements[0],
    ));
}

test "mysql stored programs round-trip" {
    try roundTrip("CREATE PROCEDURE p1(IN x INT, OUT y VARCHAR(10)) SELECT x");
    try roundTrip("CREATE PROCEDURE p2() BEGIN DECLARE a INT DEFAULT 1; SET a = a + 1; SELECT a; END");
    try roundTrip("CREATE FUNCTION f1(x INT) RETURNS INT DETERMINISTIC RETURN x + 1");
    try roundTrip("CREATE DEFINER = 'u'@'%' PROCEDURE p3() LANGUAGE SQL NOT DETERMINISTIC CONTAINS SQL SQL SECURITY INVOKER COMMENT 'c' SELECT 1");
    try roundTrip("CREATE PROCEDURE p4() BEGIN IF 1 THEN SELECT 1; ELSEIF 2 THEN SELECT 2; ELSE SELECT 3; END IF; END");
    try roundTrip("CREATE PROCEDURE p5() BEGIN CASE WHEN 1 THEN SELECT 1; ELSE SELECT 2; END CASE; END");
    try roundTrip("CREATE PROCEDURE p6() BEGIN lbl: WHILE 1 DO LEAVE lbl; END WHILE lbl; END");
    try roundTrip("CREATE PROCEDURE p7() BEGIN DECLARE x INT; DECLARE cur CURSOR FOR SELECT a FROM t; DECLARE CONTINUE HANDLER FOR NOT FOUND SET @done = 1; OPEN cur; FETCH cur INTO x; CLOSE cur; END");
    try roundTrip("CREATE PROCEDURE p8() BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'x'; GET STACKED DIAGNOSTICS CONDITION 1 @s = RETURNED_SQLSTATE; END");
    try roundTrip("CREATE TRIGGER trg1 BEFORE INSERT ON t FOR EACH ROW SET NEW.a = OLD.a + 1");
    try roundTrip("CREATE EVENT ev1 ON SCHEDULE EVERY 1 HOUR STARTS CURRENT_TIMESTAMP ON COMPLETION PRESERVE ENABLE COMMENT 'c' DO SELECT 1");
    try roundTrip("ALTER PROCEDURE p1 SQL SECURITY DEFINER COMMENT 'x'");
    try roundTrip("ALTER EVENT ev1 DISABLE");
    try roundTrip("DROP PROCEDURE IF EXISTS p1");
    try roundTrip("DROP EVENT IF EXISTS ev1");
    try roundTrip("CREATE AGGREGATE FUNCTION af1 RETURNS INT SONAME 'lib.so'");
}
