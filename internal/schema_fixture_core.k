namespace schema_fixture_core;

import std;

inline fn default_literal(ftype: const u8[:]) -> const u8[:] {
    if ftype == "i64" { return "42"; }
    if ftype == "str" { return "\"sample\""; }
    if ftype == "bool" { return "true"; }
    if ftype == "list" { return "[1,2]"; }
    return "";
}
