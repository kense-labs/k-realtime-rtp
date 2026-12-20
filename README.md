# k-realtime-rtp

K0544 · 媒体数据包 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 3550 二进制 RTP 媒体包解包：校验版本 v=2、CSRC 列表边界、填充位 P 长度与载荷切分。

## 架构与安装

根门面 [`realtime_rtp.k`](realtime_rtp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import realtime_rtp;`：

```sh
k add kense-labs/k-realtime-rtp --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](realtime_rtp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：短包、版本 1/2/3、含 CSRC 与填充字节的 RTP 包及越界填充长度组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
