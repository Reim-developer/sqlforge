//! Memory primitives with small-buffer optimization: inline
//! storage for the common small case, heap spill past it.

const small_vector = @import("small_vector.zig");
const sso_string = @import("sso_string.zig");

pub const SmallVector = small_vector.SmallVector;
pub const SsoString = sso_string.SsoString;

test {
    _ = small_vector;
    _ = sso_string;
}
