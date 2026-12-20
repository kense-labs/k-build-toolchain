import std;
import build_toolchain from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    // Min version fixed at 0.8.5
    for maj in 0..2 {
        for mn in 7..10 {
            for pat in 4..7 {
                let ge = (maj > 0) || (mn > 8) || (mn == 8 && pat >= 5);
                let eq = maj == 0 && mn == 8 && pat == 5;
                let r = build_toolchain::locate_compiler(maj, mn, pat, 0, 8, 5);
                let post = if ge { r.rc == 0 && r.exact_match == eq } else { r.rc == 2 && !r.exact_match };
                law(idx, ge, r.ok, post);
                idx += 1;
            }
        }
    }
}
