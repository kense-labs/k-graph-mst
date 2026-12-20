import std;
import graph_mst from "..";

fn main() {
    var w: i64[64] = [0; 64];
    w[0 * 8 + 1] = 2; w[1 * 8 + 2] = 3; w[0 * 8 + 2] = 10;
    let r = graph_mst::spanning_tree(w[..], 3);
    assert(r.ok && r.total_weight == 5 && r.edges == 2);

    var disc: i64[64] = [0; 64];
    disc[0 * 8 + 1] = 4;
    let bad = graph_mst::spanning_tree(disc[..], 3);
    assert(!bad.ok && bad.rc == 2);
    assert(graph_mst::mst_diagnostic(bad.rc) == "graph is disconnected; no spanning tree exists");
    // edge coverage
    let inv = graph_mst::spanning_tree(w[..], 0);
    assert(!inv.ok && inv.rc == 1 && graph_mst::mst_diagnostic(inv.rc) == "invalid graph vertex count");
    print("E2E OK");
}
