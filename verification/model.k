import std;
import template_expandpath from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for v1_i in 4 {
        for v2_i in 2 {
            for closed in 2 {
                let v1 = if v1_i == 0 { "app" } else if v1_i == 1 { ".." } else if v1_i == 2 { "a/b" } else { "" };
                let v2 = if v2_i == 0 { "mod" } else { "bad\\x" };
                let tpl = if closed == 1 { "src/{a}/{b}.k" } else { "src/{a}/{b.k" };
                let expected = closed == 1 && v1_i == 0 && v2_i == 0;
                var out = template_expandpath::PathOut { .. };
                let rc = template_expandpath::format_path(tpl, "a", v1, "b", v2, out);
                let actual = rc == 0;
                let post = if expected {
                    out.path[..] == "src/app/mod.k" && out.segments_filled == 2
                } else {
                    out.segments_filled == 0 && rc != 0
                };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
