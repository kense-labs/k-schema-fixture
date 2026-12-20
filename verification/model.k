import std;
import schema_fixture from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for t_i in 5 {
        for name_ok in 2 {
            for repeat in 2 {
                let ft = if t_i == 0 { "i64" } else if t_i == 1 { "str" } else if t_i == 2 { "bool" } else if t_i == 3 { "list" } else { "bogus" };
                let fn_ = if name_ok == 1 { "k" } else { "" };
                let flds: schema_fixture::FixtureField[1] = [schema_fixture::FixtureField { name: fn_, ftype: ft }];
                let expected = name_ok == 1 && t_i < 4;
                var o1 = schema_fixture::FixtureOut { .. };
                var o2 = schema_fixture::FixtureOut { .. };
                let rc1 = schema_fixture::sample_value(flds, o1);
                let rc2 = schema_fixture::sample_value(flds, o2);
                let actual = rc1 == 0;
                let post = if expected {
                    rc2 == 0 && o1.json[..] == o2.json[..] && o1.json[0] == 123 && o1.json[o1.json.len - 1] == 125
                } else {
                    o1.count == 0 && rc1 != 0
                };
                let _ = repeat;
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
