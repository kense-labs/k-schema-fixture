import std;
import schema_fixture from "..";

fn main() {
    let flds: schema_fixture::FixtureField[3] = [
        schema_fixture::FixtureField { name: "id", ftype: "i64" },
        schema_fixture::FixtureField { name: "name", ftype: "str" },
        schema_fixture::FixtureField { name: "ok", ftype: "bool" },
    ];
    var out = schema_fixture::FixtureOut { .. };
    assert(schema_fixture::sample_value(flds, out) == 0);
    assert(out.json[..] == "{\"id\":42,\"name\":\"sample\",\"ok\":true}" && out.count == 3);

    let bad: schema_fixture::FixtureField[1] = [schema_fixture::FixtureField { name: "x", ftype: "unknown" }];
    let rc_b = schema_fixture::sample_value(bad, out);
    assert(rc_b == 2 && schema_fixture::fixture_diagnostic(rc_b) == "unknown_field_type");
    print("E2E OK");
}
