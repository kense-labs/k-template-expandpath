namespace template_expandpath_core;

import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn is_safe_segment(seg: const u8[:]) -> bool {
    if seg.len == 0 || seg == "." || seg == ".." {
        return false;
    }
    for i in seg.len {
        let b = seg[i];
        if b == 47 || b == 92 || b == 0 {
            return false;
        }
    }
    if find(seg, "..") >= 0 {
        return false;
    }
    return true;
}
