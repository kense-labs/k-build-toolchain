import std;
import build_toolchain from "..";

fn main() {
    let ok = build_toolchain::locate_compiler(0, 8, 5, 0, 8, 5);
    assert(ok.ok && ok.exact_match);
    let newer = build_toolchain::locate_compiler(0, 9, 0, 0, 8, 5);
    assert(newer.ok && !newer.exact_match);

    let old = build_toolchain::locate_compiler(0, 8, 4, 0, 8, 5);
    assert(!old.ok && old.rc == 2);
    assert(build_toolchain::toolchain_diagnostic(old.rc) == "compiler_version_too_old");
    assert(build_toolchain::toolchain_diagnostic(99) == "unknown_error");
    let e1 = build_toolchain::locate_compiler(-1, 8, 5, 0, 8, 5);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
