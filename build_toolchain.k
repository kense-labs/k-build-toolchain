namespace build_toolchain;

import std;
import .internal.build_toolchain_core;

struct ToolchainMatch {
    ok:          bool = false,
    rc:          i64  = 0,
    exact_match: bool = false,
}

inline fn toolchain_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_version_component"; }
    if rc == 2 { return "compiler_version_too_old"; }
    return "unknown_error";
}

inline fn locate_compiler(maj: i64, minor: i64, pat: i64, min_maj: i64, min_minor: i64, min_pat: i64) -> ToolchainMatch {
    if maj < 0 || minor < 0 || pat < 0 || min_maj < 0 || min_minor < 0 || min_pat < 0 {
        return ToolchainMatch { ok: false, rc: 1, .. };
    }
    let cmp = build_toolchain_core::cmp_semver(maj, minor, pat, min_maj, min_minor, min_pat);
    if cmp < 0 {
        return ToolchainMatch { ok: false, rc: 2, exact_match: false };
    }
    return ToolchainMatch { ok: true, rc: 0, exact_match: cmp == 0 };
}
