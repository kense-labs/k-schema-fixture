namespace schema_fixture;

import std;
import .internal.schema_fixture_core;

struct FixtureField {
    name:  u8[..23] = "",
    ftype: u8[..15] = "",
}

struct FixtureOut {
    json:  u8[..255] = "",
    count: i64       = 0,
}

inline fn fixture_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_field_name"; }
    if rc == 2 { return "unknown_field_type"; }
    return "output_overflow";
}

inline fn sample_value(fields: const FixtureField[:], out: FixtureOut&) -> i64 {
    out = FixtureOut { .. };
    var buf = str("{");
    for i in fields.len {
        let f = fields[i];
        if f.name.len == 0 {
            return 1;
        }
        let sample = schema_fixture_core::default_literal(f.ftype[..]);
        if sample.len == 0 {
            return 2;
        }
        if i > 0 {
            buf.push(44);
        }
        buf.push(34);
        buf.append(f.name[..]);
        buf.append("\":");
        buf.append(sample);
    }
    buf.push(125);
    if buf.len > 255 {
        return 3;
    }
    out = FixtureOut { json: buf[..], count: fields.len };
    return 0;
}
