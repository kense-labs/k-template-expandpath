namespace template_expandpath_core;

import std;

fn is_safe_segment(seg: const u8[:]) -> bool {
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
