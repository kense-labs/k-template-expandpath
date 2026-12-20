import std;
import template_expandpath from "..";

fn main() {
    var out = template_expandpath::PathOut { .. };
    assert(template_expandpath::format_path("out/{pkg}/{name}.k", "pkg", "core", "name", "init", out) == 0);
    assert(out.path[..] == "out/core/init.k" && out.segments_filled == 2);

    // Path traversal segment blocked
    let rc_t = template_expandpath::format_path("out/{pkg}/{name}.k", "pkg", "..", "name", "init", out);
    assert(rc_t == 2 && template_expandpath::expandpath_diagnostic(rc_t) == "unsafe_segment_injection" && out.path[..] == "");

    // Embedded ".." segment, unknown placeholder & diagnostic
    assert(template_expandpath::format_path("out/{pkg}", "pkg", "a..b", "name", "init", out) == 2);
    let rc_u = template_expandpath::format_path("out/{other}", "pkg", "core", "name", "init", out);
    assert(rc_u == 3 && template_expandpath::expandpath_diagnostic(rc_u) == "unknown_placeholder_or_overflow");
    print("E2E OK");
}
