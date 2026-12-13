//! Message and label text for diagnostic
//! rendering.
//!
//! The catalog maps every parse diagnostic kind
//! and every schema diagnostic kind to the
//! message on the `error:` line and the label
//! under the carets; `PlainText` carries
//! caller-supplied text instead. All text is
//! written as one sanitized line, so a message or
//! label cannot break the layout or inject
//! terminal escapes. Where the text sits is the
//! concern of render.zig and layout.zig.

const std = @import("std");
const diag_mod = @import("diag");
const schema_mod = @import("schema");
const width_mod = @import("width.zig");

pub const PlainText = struct {
    message: []const u8,
    label: []const u8,

    pub fn writeMessage(self: PlainText, writer: *std.Io.Writer) !void {
        try writeInline(writer, self.message);
    }

    pub fn writeLabel(self: PlainText, writer: *std.Io.Writer) !void {
        try writeInline(writer, self.label);
    }

    pub fn hasLabel(self: PlainText) bool {
        return self.label.len > 0;
    }
};

pub const ParseText = struct {
    diag: diag_mod.Diagnostic,

    pub fn writeMessage(self: ParseText, writer: *std.Io.Writer) !void {
        const diag = self.diag;
        switch (diag.kind) {
            .not_implemented => try writer.writeAll("dialect not implemented"),
            .unexpected_token => {
                try writer.writeAll("unexpected ");
                if (diag.found.len > 0) {
                    try writeInline(writer, diag.found);
                } else {
                    try writer.writeAll("token");
                }
            },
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
            try writer.writeAll(", expected ");
            try writeInline(writer, diag.expected);
        }
        if (diag.kind != .unexpected_token and diag.found.len > 0) {
            try writer.writeAll(", found ");
            try writeInline(writer, diag.found);
        }
    }

    pub fn writeLabel(self: ParseText, writer: *std.Io.Writer) !void {
        const diag = self.diag;
        switch (diag.kind) {
            .not_implemented => try writer.writeAll("not implemented"),
            .unexpected_token, .unexpected_eof => {
                if (diag.expected.len > 0) {
                    try writer.writeAll("expected ");
                    try writeInline(writer, diag.expected);
                } else if (diag.kind == .unexpected_eof) {
                    try writer.writeAll("input ends here");
                } else {
                    try writer.writeAll("unexpected token");
                }
            },
            .unterminated_string => try writer.writeAll("this string literal is not closed"),
            .unterminated_quoted_ident => try writer.writeAll("this quoted identifier is not closed"),
            .unterminated_comment => try writer.writeAll("this comment is not closed"),
            .unterminated_dollar_string => try writer.writeAll("this dollar-quoted string is not closed"),
            .invalid_number => try writer.writeAll("invalid numeric literal"),
            .invalid_character => try writer.writeAll("invalid character"),
            .invalid_escape => try writer.writeAll("invalid escape sequence"),
            .invalid_blob => try writer.writeAll("invalid blob literal"),
            .expected_expression => try writer.writeAll("expected expression"),
            .expected_identifier => try writer.writeAll("expected identifier"),
            .expected_statement => try writer.writeAll("expected statement"),
            .too_deep => try writer.writeAll("nesting is too deep here"),
            .trailing_input => try writer.writeAll("extra input starts here"),
            .invalid_parameter => try writer.writeAll("invalid parameter placeholder"),
            .empty_input => try writer.writeAll("no statement here"),
            .unsupported => try writer.writeAll("unsupported syntax"),
        }
    }

    pub fn hasLabel(self: ParseText) bool {
        _ = self;
        return true;
    }
};

pub const SchemaText = struct {
    diag: schema_mod.Diagnostic,

    pub fn writeMessage(self: SchemaText, writer: *std.Io.Writer) !void {
        if (self.diag.message.len > 0) {
            try writeInline(writer, self.diag.message);
            return;
        }
        try writeSchemaKindText(writer, self.diag.kind, self.diag.name);
    }

    pub fn writeLabel(self: SchemaText, writer: *std.Io.Writer) !void {
        try writeSchemaKindText(writer, self.diag.kind, "");
    }

    pub fn hasLabel(self: SchemaText) bool {
        _ = self;
        return true;
    }
};

/// The failure-class text of a schema kind, with
/// the offending name appended when one is given
/// and the class names a named object.
fn writeSchemaKindText(
    writer: *std.Io.Writer,
    kind: schema_mod.DiagnosticKind,
    name: []const u8,
) !void {
    const text: []const u8 = switch (kind) {
        .parse_error => "statement does not parse",
        .unknown_table => "no such table",
        .unknown_column => "no such column",
        .unknown_index => "no such index",
        .unknown_trigger => "no such trigger",
        .ambiguous_column => "ambiguous column",
        .unknown_schema => "no such schema",
        .duplicate_table => "duplicate table",
        .duplicate_column => "duplicate column",
        .arity_mismatch => "wrong number of columns",
        .type_mismatch => "incompatible types",
        .generated_column_write => "cannot write a generated column",
        .unknown_function => "no such function",
        .function_arity => "wrong number of arguments",
        .aggregate_misuse => "aggregate function is not allowed here",
        .ungrouped_column => "column is neither grouped nor aggregated",
        .invalid_literal => "invalid literal",
        .unknown_type => "no such type",
        .ordinal_out_of_range => "ordinal is out of range",
        .subquery_arity => "subquery returns more than one column",
        .missing_alias => "missing alias",
        .constraint_violation => "constraint violation",
        .unknown_collation => "no such collation",
        .generated_column_loop => "generated columns form a cycle",
        .duplicate_object => "name is already taken",
        .too_many_columns => "too many columns",
        .misplaced_clause => "clause is not allowed here",
        .too_many_from_terms => "too many FROM terms",
        .too_many_compound_terms => "too many compound terms",
    };
    try writer.writeAll(text);
    if (name.len > 0) {
        try writer.writeAll(": ");
        try writeInline(writer, name);
    }
}

/// Write single-line text: control characters become
/// spaces and invalid UTF-8 bytes become the
/// replacement character, so message and label text
/// cannot break the layout or inject escapes.
fn writeInline(writer: *std.Io.Writer, text: []const u8) !void {
    var rest = text;
    while (rest.len > 0) {
        const unit = width_mod.decodeFirst(rest);
        if (unit.codepoint) |cp| {
            if (width_mod.isSanitized(cp)) {
                try writer.writeByte(' ');
            } else {
                try writer.writeAll(rest[0..unit.len]);
            }
        } else {
            try writer.writeAll("\u{fffd}");
        }
        rest = rest[unit.len..];
    }
}
