//! Million-scale seeded mutation fuzzer.
//!
//! Mutates corpus statements (byte flips, truncations,
//! span deletions and duplications, token swaps,
//! splices, nesting bombs, byte garbage) and requires
//! the parser to answer every mutation with a value or
//! a positioned diagnostic, never a panic. Accepted
//! mutations must also satisfy the round-trip
//! invariant: print, reparse, and compare ASTs.
//!
//! Usage: zig build fuzz-scale [-Dfuzz-count=N] [-Dfuzz-seed=S]
//! The run is deterministic for a given seed; a
//! failure prints the mutation index and writes the
//! input to mutation-failure.sql.

const std = @import("std");
const sqlforge = @import("sqlforge");

const accept_corpus = @embedFile("accept_corpus");
const tcl_corpus = @embedFile("tcl_corpus");
const sqlsmith_corpus = @embedFile("sqlsmith_corpus");

const max_input = 8192;

/// Seeds are the printed forms of corpus statements
/// that parse in SQLite mode. Shards separate
/// statements with --# lines; statements the parser
/// rejects (the corpora carry oracle-agreeing
/// rejections) are skipped.
fn collectSeeds(allocator: std.mem.Allocator, seeds: *std.ArrayList([]const u8)) !void {
    for ([_][]const u8{ accept_corpus, tcl_corpus, sqlsmith_corpus }) |corpus| {
        var chunks = std.mem.splitSequence(u8, corpus, "\n--#\n");
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            var parsed = sqlforge.parse(allocator, trimmed, .sqlite) catch continue;
            defer parsed.deinit();
            for (parsed.statements) |*stmt| {
                var out: std.Io.Writer.Allocating = .init(allocator);
                try parsed.printStatement(&out.writer, stmt);
                try seeds.append(allocator, try out.toOwnedSlice());
            }
        }
    }
}

fn isTokenByte(c: u8) bool {
    return std.ascii.isAlphanumeric(c) or c == '_' or c == '$';
}

/// Split into token spans (maximal token-byte runs and
/// single other bytes).
fn tokenSpans(buf: []const u8, spans: *[512][2]usize) usize {
    var n: usize = 0;
    var i: usize = 0;
    while (i < buf.len and n < spans.len) {
        if (std.ascii.isWhitespace(buf[i])) {
            i += 1;
            continue;
        }
        const start = i;
        if (isTokenByte(buf[i])) {
            while (i < buf.len and isTokenByte(buf[i])) i += 1;
        } else {
            i += 1;
        }
        spans[n] = .{ start, i };
        n += 1;
    }
    return n;
}

fn mutate(random: std.Random, seeds: []const []const u8, buf: []u8) []const u8 {
    const seed = seeds[random.uintLessThan(usize, seeds.len)];
    var len: usize = @min(seed.len, buf.len);
    @memcpy(buf[0..len], seed[0..len]);
    const rounds = 1 + random.uintLessThan(usize, 4);
    for (0..rounds) |_| {
        switch (random.uintLessThan(u8, 9)) {
            0 => { // flip a byte
                if (len > 0) buf[random.uintLessThan(usize, len)] = random.int(u8);
            },
            1 => { // truncate
                if (len > 1) len = random.uintLessThan(usize, len);
            },
            2 => { // insert a byte
                if (len < buf.len) {
                    const at = random.uintLessThan(usize, len + 1);
                    std.mem.copyBackwards(u8, buf[at + 1 .. len + 1], buf[at..len]);
                    buf[at] = random.int(u8);
                    len += 1;
                }
            },
            3 => { // delete a span
                if (len > 2) {
                    const at = random.uintLessThan(usize, len);
                    const span = @min(1 + random.uintLessThan(usize, 16), len - at);
                    std.mem.copyForwards(u8, buf[at .. len - span], buf[at + span .. len]);
                    len -= span;
                }
            },
            4 => { // duplicate a span
                if (len > 0 and len < buf.len) {
                    const at = random.uintLessThan(usize, len);
                    const span = @min(1 + random.uintLessThan(usize, 24), @min(len - at, buf.len - len));
                    std.mem.copyBackwards(u8, buf[at + span .. len + span], buf[at..len]);
                    @memcpy(buf[at + span .. at + 2 * span], buf[at .. at + span]);
                    len += span;
                }
            },
            5 => { // swap two tokens
                var spans: [512][2]usize = undefined;
                const n = tokenSpans(buf[0..len], &spans);
                if (n >= 2) {
                    const a = spans[random.uintLessThan(usize, n)];
                    const b = spans[random.uintLessThan(usize, n)];
                    if (a[0] != b[0]) {
                        var tmp: [256]u8 = undefined;
                        const alen = @min(a[1] - a[0], tmp.len);
                        @memcpy(tmp[0..alen], buf[a[0] .. a[0] + alen]);
                        const blen = @min(b[1] - b[0], tmp.len);
                        if (a[1] - a[0] == b[1] - b[0]) {
                            @memcpy(buf[a[0] .. a[0] + blen], buf[b[0] .. b[0] + blen]);
                            @memcpy(buf[b[0] .. b[0] + alen], tmp[0..alen]);
                        }
                    }
                }
            },
            6 => { // splice with another seed
                const other = seeds[random.uintLessThan(usize, seeds.len)];
                const cut = random.uintLessThan(usize, len + 1);
                const take = @min(other.len, buf.len - cut);
                @memcpy(buf[cut .. cut + take], other[0..take]);
                len = cut + take;
            },
            7 => { // nesting bomb
                const depth = 50 + random.uintLessThan(usize, 400);
                if (len + 2 * depth + 8 < buf.len) {
                    std.mem.copyBackwards(u8, buf[depth .. len + depth], buf[0..len]);
                    @memset(buf[0..depth], '(');
                    @memset(buf[len + depth .. len + 2 * depth], ')');
                    len += 2 * depth;
                }
            },
            else => { // byte garbage
                const n = @min(1 + random.uintLessThan(usize, 64), buf.len);
                for (0..n) |i| buf[i] = random.int(u8);
                len = n;
            },
        }
    }
    return buf[0..len];
}

fn exercise(allocator: std.mem.Allocator, source: []const u8) !bool {
    var diag: sqlforge.Diagnostic = undefined;
    var parsed = sqlforge.parseWithDiagnostic(allocator, source, .sqlite, &diag) catch |err| switch (err) {
        error.OutOfMemory => return false,
        error.ParseError, error.NotImplemented => {
            if (diag.span.start > source.len or diag.span.start + diag.span.len > source.len) return error.BadDiagnostic;
            var discard: std.Io.Writer.Discarding = .init(&.{});
            try diag.render(source, &discard.writer);
            return false;
        },
    };
    defer parsed.deinit();
    const printed = parsed.printStatementsAlloc(allocator) catch return true;
    var reparsed = sqlforge.parse(allocator, printed, .sqlite) catch |err| switch (err) {
        error.OutOfMemory => return true,
        error.ParseError, error.NotImplemented => return error.RoundTripFailed,
    };
    defer reparsed.deinit();
    if (parsed.statements.len != reparsed.statements.len) return error.RoundTripFailed;
    for (parsed.statements, reparsed.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed, b)) return error.RoundTripFailed;
    }
    return true;
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    var count: usize = 1_000_000;
    var seed: u64 = 0x5eed;
    var args = try init.minimal.args.iterateAllocator(allocator);
    defer args.deinit();
    _ = args.skip();
    while (args.next()) |arg| {
        if (std.mem.eql(u8, arg, "--count")) {
            count = try std.fmt.parseInt(usize, args.next() orelse return error.MissingValue, 10);
        } else if (std.mem.eql(u8, arg, "--seed")) {
            seed = try std.fmt.parseInt(u64, args.next() orelse return error.MissingValue, 0);
        } else {
            std.debug.print("unknown argument: {s}\n", .{arg});
            return error.UnknownArgument;
        }
    }
    var seeds: std.ArrayList([]const u8) = .empty;
    defer seeds.deinit(allocator);
    try collectSeeds(allocator, &seeds);
    var prng = std.Random.DefaultPrng.init(seed);
    const random = prng.random();
    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();
    var buf: [max_input]u8 = undefined;
    var accepted: usize = 0;
    var rejected: usize = 0;
    for (0..count) |i| {
        const input = mutate(random, seeds.items, &buf);
        const ok = exercise(arena.allocator(), input) catch |err| {
            std.debug.print("mutation {d} failed: {s}\n", .{ i, @errorName(err) });
            const file = try std.Io.Dir.cwd().createFile(init.io, "mutation-failure.sql", .{});
            defer file.close(init.io);
            try file.writeStreamingAll(init.io, input);
            return err;
        };
        if (ok) accepted += 1 else rejected += 1;
        _ = arena.reset(.retain_capacity);
        if ((i + 1) % 100_000 == 0) {
            std.debug.print("{d}/{d} mutations\n", .{ i + 1, count });
        }
    }
    std.debug.print("mutations={d} accepted={d} rejected={d} roundtrip_failures=0 seed=0x{x}\n", .{
        count, accepted, rejected, seed,
    });
}
