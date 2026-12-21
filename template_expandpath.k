namespace template_expandpath;

import std;
import .internal.template_expandpath_core;

struct PathOut {
    path:            u8[..127] = "",
    segments_filled: i64       = 0,
}

fn expandpath_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unclosed_placeholder"; }
    if rc == 2 { return "unsafe_segment_injection"; }
    return "unknown_placeholder_or_overflow";
}

fn format_path(tpl: const u8[:], k1: const u8[:], v1: const u8[:], k2: const u8[:], v2: const u8[:], out: PathOut&) -> i64 {
    out = PathOut { .. };
    var buf:    u8[>..] = [];
    var filled: i64     = 0;
    var p:      i64     = 0;

    while p < tpl.len {
        if tpl[p] == 123 {
            let rel = find(template_expandpath_core::_k_sub(tpl[..], p + 1, tpl.len), "}");
            if rel <= 0 { return 1; }
            let key = template_expandpath_core::_k_sub(tpl[..], p + 1, p + 1 + rel);
            p = p + 2 + rel;
            var val: const u8[:] = "";
            if key == k1 {
                val = v1;
            } else if key == k2 {
                val = v2;
            } else {
                return 3;
            }
            if !template_expandpath_core::is_safe_segment(val) {
                return 2;
            }
            buf.append(val);
            filled += 1;
        } else {
            buf.push(tpl[p]);
            p += 1;
        }
        if buf.len > 127 { return 3; }
    }
    out = PathOut { path: buf[..], segments_filled: filled };
    return 0;
}
