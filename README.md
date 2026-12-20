# k-graph-mst

K0768 · 最小生成树 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Prim 最小生成树求解器，在无向正权连通图上构造总权值最小的 n-1 条生成树边，非连通图返回明确诊断。

## 架构与安装

根门面 [`graph_mst.k`](graph_mst.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_mst;`：

```sh
k add kense-labs/k-graph-mst --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_mst.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 节点无向图边权与连通/非连通组合共 24 组最小生成树计算。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
