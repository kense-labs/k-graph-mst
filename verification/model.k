import std;
import graph_mst from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for e01 in 0..3 {
        for e12 in 0..3 {
            for e02 in 0..3 {
                var w: i64[64] = [0; 64];
                w[0 * 8 + 1] = e01;
                w[1 * 8 + 2] = e12;
                w[0 * 8 + 2] = e02;
                let cnt = (if e01 > 0 { 1 } else { 0 }) + (if e12 > 0 { 1 } else { 0 }) + (if e02 > 0 { 1 } else { 0 });
                let exp = cnt >= 2;
                var wtot: i64 = 0;
                if exp {
                    if cnt == 2 { wtot = e01 + e12 + e02; }
                    else {
                        let mx = if e01 >= e12 && e01 >= e02 { e01 } else if e12 >= e02 { e12 } else { e02 };
                        wtot = e01 + e12 + e02 - mx;
                    }
                }
                let r = graph_mst::spanning_tree(w[..], 3);
                let post = if exp { r.rc == 0 && r.total_weight == wtot && r.edges == 2 } else { r.rc > 0 && r.edges == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
