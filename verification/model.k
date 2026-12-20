import std;
import embedded_power from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let buds = [-10, -1, 0, 5, 10, 99, 100, 999, 1000, 5000];
    for bi in 0..10 {
        for dma in 0..2 {
            let b = buds[bi];
            let exp = b >= 0;
            var wm: i64 = 0;
            if b >= 1000 { wm = 3; }
            else if b >= 100 { wm = 2; }
            else if b >= 10 { wm = 1; }
            if dma == 1 && wm > 1 { wm = 1; }
            let r = embedded_power::select_mode(b, dma == 1);
            let post = if exp { r.rc == 0 && r.mode == wm } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
