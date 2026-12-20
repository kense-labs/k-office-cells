# k-office-cells

K1388 · 稀疏单元格模型 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

稀疏工作表单元格存储模型，按 `(row, col)` 坐标键值写入或清空空单元，严格维护非空计数与容量上限。

## 架构与安装

根门面 [`office_cells.k`](office_cells.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_cells;`：

```sh
k add kense-labs/k-office-cells --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_cells.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：行列坐标、写入值（含清空 0）与稀疏槽容量共 48 组稀疏单元验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
