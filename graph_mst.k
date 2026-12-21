namespace graph_mst;

import std;
import .internal.graph_mst_core;

struct MstResult {
    ok:           bool = false,
    rc:           i64  = 0,
    total_weight: i64  = 0,
    edges:        i64  = 0,
}

inline fn mst_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid graph vertex count"; }
    return "graph is disconnected; no spanning tree exists";
}

inline fn spanning_tree(w: const i64[:], n: i64) -> MstResult {
    if n <= 0 || n > 8 || w.len < 64 {
        return MstResult { ok: false, rc: 1, total_weight: 0, edges: 0 };
    }
    let inf: i64 = 1000000;
    var key:    i64[8]  = [1000000; 8];
    var in_mst: bool[8] = [false; 8];
    key[0] = 0;
    var total:  i64 = 0;
    var picked: i64 = 0;
    for step in 0..n {
        var u: i64 = -1;
        for i in 0..n {
            if !in_mst[(i) & 7] && key[(i) & 7] < inf && (u == -1 || key[(i) & 7] < key[(u) & 7]) { u = i; }
        }
        if u == -1 { return MstResult { ok: false, rc: 2, total_weight: 0, edges: 0 }; }
        in_mst[(u) & 7] = true;
        total += key[u];
        picked += 1;
        for v in 0..n {
            let wt = graph_mst_core::undirected_w(w, u, v);
            if !in_mst[v] && wt > 0 && wt < key[v] { key[v] = wt; }
        }
    }
    return MstResult { ok: true, rc: 0, total_weight: total, edges: picked - 1 };
}
