//! Parse diagnostics: positioned errors reported as values.

const std = @import("std");
const span_mod = @import("span");
const Span = span_mod.Span;

/// Classification of a parse failure.
pub const Kind = enum {
    /// The selected dialect is not implemented yet.
    not_implemented,
    /// A token that does not fit the grammar at this position.
    unexpected_token,
    /// The input ended where more input was required.
    unexpected_eof,
    /// A string literal with no closing quote.
    unterminated_string,
    /// A quoted identifier with no closing quote.
    unterminated_quoted_ident,
    /// A block comment with no closing delimiter.
    unterminated_comment,
    /// A dollar-quoted string with no closing tag.
    unterminated_dollar_string,
    /// A numeric literal that is malformed.
    invalid_number,
    /// A byte that cannot start any token.
    invalid_character,
    /// A malformed escape sequence in an E-string.
    invalid_escape,
    /// A blob literal with an odd or invalid hex digit count.
    invalid_blob,
    /// An expression was required at this position.
    expected_expression,
    /// An identifier was required at this position.
    expected_identifier,
    /// A statement was required at this position.
    expected_statement,
    /// Nesting exceeded the parser depth limit.
    too_deep,
    /// Extra input follows a complete single statement.
    trailing_input,
    /// A parameter placeholder is malformed.
    invalid_parameter,
    /// The input contains no statement.
    empty_input,
    /// A construct outside the supported grammar.
    unsupported,
};

/// A positioned parse error. `expected` and `found` are static
/// descriptions (never allocated); `span` locates the failure.
pub const Diagnostic = struct {
    span: Span,
    kind: Kind,
    expected: []const u8 = "",
    found: []const u8 = "",

    /// Render as `line:col: message` against the source text.
    pub fn render(diag: Diagnostic, source: []const u8, writer: *std.Io.Writer) !void {
        const lc = span_mod.lineCol(source, diag.span.start);
        try writer.print("{d}:{d}: ", .{ lc.line, lc.col });
        switch (diag.kind) {
            .not_implemented => try writer.writeAll("dialect not implemented"),
            .unexpected_token => try writer.print("unexpected {s}", .{diag.found}),
            .unexpected_eof => try writer.writeAll("unexpected end of input"),
            .unterminated_string => try writer.writeAll("unterminated string literal"),
            .unterminated_quoted_ident => try writer.writeAll("unterminated quoted identifier"),
            .unterminated_comment => try writer.writeAll("unterminated comment"),
            .unterminated_dollar_string => try writer.writeAll("unterminated dollar-quoted string"),
            .invalid_number => try writer.writeAll("invalid numeric literal"),
            .invalid_character => try writer.writeAll("invalid character"),
            .invalid_escape => try writer.writeAll("invalid escape sequence"),
            .invalid_blob => try writer.writeAll("invalid blob literal"),
            .expected_expression => try writer.writeAll("expected expression"),
            .expected_identifier => try writer.writeAll("expected identifier"),
            .expected_statement => try writer.writeAll("expected statement"),
            .too_deep => try writer.writeAll("input nested too deeply"),
            .trailing_input => try writer.writeAll("unexpected trailing input"),
            .invalid_parameter => try writer.writeAll("invalid parameter placeholder"),
            .empty_input => try writer.writeAll("input contains no statement"),
            .unsupported => try writer.writeAll("unsupported syntax"),
        }
        if (diag.expected.len > 0) {
            try writer.print(", expected {s}", .{diag.expected});
        }
        if (diag.kind != .unexpected_token and diag.found.len > 0) {
            try writer.print(", found {s}", .{diag.found});
        }
    }
};

test "diagnostic render" {
    const src = "SELECT * FORM t";
    const diag: Diagnostic = .{
        .span = .{ .start = 9, .len = 4 },
        .kind = .unexpected_token,
        .expected = "FROM",
        .found = "identifier 'FORM'",
    };
    var buf: [128]u8 = undefined;
    var w: std.Io.Writer = .fixed(&buf);
    try diag.render(src, &w);
    try std.testing.expectEqualStrings("1:10: unexpected identifier 'FORM', expected FROM", w.buffered());
}
