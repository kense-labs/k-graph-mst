# 有限域契约验证

- 实现提交 `74af1bd2febccc60b1377ad95f936be00f169317`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Prim 最小生成树求解器，在无向正权连通图上构造总权值最小的 n-1 条生成树边，非连通图返回明确诊断。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 20 个，为假的有 7 个。
- 输入边界为3 节点无向图边权与连通/非连通组合共 24 组最小生成树计算。
- 契约文件 SHA-256 为 `43bdfaa05486f6aa3b8ee49e3e59b8300410b374cb44b3b4717c9805272c0a73`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if u == -1 { return MstResult { ok: false, rc: 2, total_weight: 0, edges: 0 }; }` 改为 `        if u == -1 { break; }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
