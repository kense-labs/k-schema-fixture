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

    let empty_n: schema_fixture::FixtureField[1] = [schema_fixture::FixtureField { name: "", ftype: "i64" }];
    assert(schema_fixture::sample_value(empty_n, out) == 1);
    let big: schema_fixture::FixtureField[8] = [
        schema_fixture::FixtureField { name: "fixture_field_name_0001", ftype: "str" },
        schema_fixture::FixtureField { name: "fixture_field_name_0002", ftype: "str" },
        schema_fixture::FixtureField { name: "fixture_field_name_0003", ftype: "str" },
        schema_fixture::FixtureField { name: "fixture_field_name_0004", ftype: "str" },
        schema_fixture::FixtureField { name: "fixture_field_name_0005", ftype: "str" },
        schema_fixture::FixtureField { name: "fixture_field_name_0006", ftype: "str" },
        schema_fixture::FixtureField { name: "fixture_field_name_0007", ftype: "str" },
        schema_fixture::FixtureField { name: "fixture_field_name_0008", ftype: "str" },
    ];
    assert(schema_fixture::sample_value(big, out) == 3);
    assert(schema_fixture::fixture_diagnostic(3) == "output_overflow");
    print("E2E OK");
}
