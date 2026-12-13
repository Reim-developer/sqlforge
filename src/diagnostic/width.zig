//! Display width of source text for diagnostic
//! rendering.
//!
//! Width is measured in terminal cells, not bytes:
//! East Asian wide and fullwidth code points count
//! as two cells, combining marks, variation
//! selectors, and joiners count as zero, and every
//! other code point counts as one. The tables are
//! deliberately minimal - the principal combining
//! blocks and the wide ranges - rather than a full
//! Unicode width database; a code point outside the
//! tables counts as one cell. Invalid UTF-8 bytes
//! and control characters count as one cell each
//! and render as the replacement character, so
//! hostile source text cannot inject terminal
//! escapes through a rendered diagnostic.

const std = @import("std");

/// One decoded unit of source text: its byte length,
/// its code point (null for an invalid byte), and
/// its display width in terminal cells. A tab has
/// width 0 here; the renderer expands tabs against
/// tab stops, which depend on the column.
pub const Unit = struct {
    len: usize,
    codepoint: ?u21,
    width: usize,
};

/// Decode the first unit of `text`, which must not
/// be empty.
pub fn decodeFirst(text: []const u8) Unit {
    const byte = text[0];
    if (byte < 0x80) {
        return .{
            .len = 1,
            .codepoint = byte,
            .width = if (byte == '\t') 0 else 1,
        };
    }
    const len = std.unicode.utf8ByteSequenceLength(byte) catch
        return .{ .len = 1, .codepoint = null, .width = 1 };
    if (len > text.len) return .{ .len = 1, .codepoint = null, .width = 1 };
    const cp = std.unicode.utf8Decode(text[0..len]) catch
        return .{ .len = 1, .codepoint = null, .width = 1 };
    return .{ .len = len, .codepoint = cp, .width = codepointWidth(cp) };
}

/// Display width of one code point in terminal
/// cells: 0, 1, or 2, per the tables above.
pub fn codepointWidth(cp: u21) usize {
    if (isZeroWidth(cp)) return 0;
    if (isWide(cp)) return 2;
    return 1;
}

/// Whether a code point must not reach the terminal
/// as itself: C0 and C1 controls, DEL, and the
/// bidirectional formatting controls. The renderer
/// substitutes the replacement character.
pub fn isSanitized(cp: u21) bool {
    return cp < 0x20 or (cp >= 0x7f and cp <= 0x9f) or
        (cp >= 0x202a and cp <= 0x202e) or
        (cp >= 0x2066 and cp <= 0x2069) or cp == 0xfeff;
}

fn isZeroWidth(cp: u21) bool {
    return switch (cp) {
        // Combining diacritical marks and the other
        // principal combining blocks.
        0x0300...0x036f,
        0x0483...0x0489,
        0x0591...0x05bd,
        0x05bf,
        0x05c1...0x05c2,
        0x05c4...0x05c7,
        0x0610...0x061a,
        0x064b...0x065f,
        0x0670,
        0x06d6...0x06dc,
        0x0e31,
        0x0e34...0x0e3a,
        0x0e47...0x0e4e,
        0x1ab0...0x1aff,
        0x1dc0...0x1dff,
        0x20d0...0x20ff,
        0xfe20...0xfe2f,
        // Variation selectors.
        0xfe00...0xfe0f,
        0xe0100...0xe01ef,
        // Zero-width space, joiner, and non-joiner.
        0x200b...0x200d,
        => true,
        else => false,
    };
}

fn isWide(cp: u21) bool {
    return switch (cp) {
        // Hangul Jamo, CJK radicals through unified
        // ideographs, Hangul syllables, compatibility
        // ideographs, vertical and small forms,
        // fullwidth forms, and the wide emoji blocks.
        0x1100...0x115f,
        0x2e80...0x303e,
        0x3041...0x33ff,
        0x3400...0x4dbf,
        0x4e00...0x9fff,
        0xa000...0xa4cf,
        0xac00...0xd7a3,
        0xf900...0xfaff,
        0xfe10...0xfe19,
        0xfe30...0xfe6f,
        0xff00...0xff60,
        0xffe0...0xffe6,
        0x1f300...0x1f64f,
        0x1f900...0x1f9ff,
        0x20000...0x3fffd,
        => true,
        else => false,
    };
}

test "codepoint widths" {
    try std.testing.expectEqual(@as(usize, 1), codepointWidth('a'));
    try std.testing.expectEqual(@as(usize, 2), codepointWidth(0x4e2d)); // CJK
    try std.testing.expectEqual(@as(usize, 2), codepointWidth(0xff21)); // fullwidth A
    try std.testing.expectEqual(@as(usize, 0), codepointWidth(0x0301)); // combining acute
    try std.testing.expectEqual(@as(usize, 0), codepointWidth(0xfe0f)); // variation selector
    try std.testing.expectEqual(@as(usize, 0), codepointWidth(0x200d)); // ZWJ
    try std.testing.expectEqual(@as(usize, 1), codepointWidth(0x00e9)); // e-acute, precomposed
}

test "decodeFirst handles invalid bytes" {
    const bad = decodeFirst("\xffx");
    try std.testing.expectEqual(@as(usize, 1), bad.len);
    try std.testing.expectEqual(@as(?u21, null), bad.codepoint);
    const wide = decodeFirst("\xe4\xb8\xadx");
    try std.testing.expectEqual(@as(usize, 3), wide.len);
    try std.testing.expectEqual(@as(usize, 2), wide.width);
}
