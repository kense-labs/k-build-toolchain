# k-build-toolchain

K0890 · 编译器发现 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

编译器工具链版本发现与兼容性校验器，按主/次/修订三元组字典序比较探测版本是否满足最低版本门槛。

## 架构与安装

根门面 [`build_toolchain.k`](build_toolchain.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import build_toolchain;`：

```sh
k add kense-labs/k-build-toolchain --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](build_toolchain.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：候选版本三元组与最低要求版本组合共 36 组工具链匹配验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
