namespace build_toolchain_core;

import std;

inline fn cmp_semver(a_maj: i64, a_min: i64, a_pat: i64, b_maj: i64, b_min: i64, b_pat: i64) -> i64 {
    if a_maj != b_maj { return if a_maj < b_maj { -1 } else { 1 }; }
    if a_min != b_min { return if a_min < b_min { -1 } else { 1 }; }
    if a_pat != b_pat { return if a_pat < b_pat { -1 } else { 1 }; }
    return 0;
}
