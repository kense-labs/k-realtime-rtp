# 媒体数据包接口草案

建议导入名为 `realtime_rtp`。以下为讨论用伪签名，未承诺 K ABI。

```text
unpack_packet(input, options) -> Result
rtp_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带序号媒体分片，首个夹具使用「为媒体数据包构造最小有效带序号媒体分片，调用 unpack_packet。对照组覆盖连续、重复及乱序帧」 |
| 成功 | 返回排序事件与时钟，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缓冲超限时有明确丢弃策略 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
