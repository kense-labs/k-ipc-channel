# k-ipc-channel

K1115 · 多路子进程通道 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多路子进程通信通道管理器，分配唯一子通道 ID 并在子进程退出或通道表满时拒绝新建。

## 架构与安装

根门面 [`ipc_channel.k`](ipc_channel.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ipc_channel;`：

```sh
k add kense-labs/k-ipc-channel --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ipc_channel.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：子进程存活状态、已开通道数 0..4 与流方向标志共 32 组通道打开校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
