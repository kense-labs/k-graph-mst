namespace graph_mst_core;

import std;

inline fn undirected_w(w: const i64[:], u: i64, v: i64) -> i64 {
    let a = w[u * 8 + v];
    let b = w[v * 8 + u];
    if a > 0 && b > 0 { return if a < b { a } else { b }; }
    return if a > 0 { a } else { b };
}
