# 媒体数据包设计

## 责任范围

在实时媒体传输场景中处理带序号媒体分片，仅负责媒体数据包，向调用方交付排序事件与时钟。同领域的其他功能保持独立，见[职责分工](https://github.com/kense-labs/kense/tree/main/ecosystem/tracks/realtime.md)。

## 技术路径

- 建议采用独立设计。先核对 net 已提供的能力，记录可以直接复用的接口和缺口。
- 依赖评审建议为「[k-net-url](https://github.com/kense-labs/k-net-url)」。这些引用只用于设计评审，不代表运行时依赖。
- 调用 `unpack_packet` 时的约束为「缓冲超限时有明确丢弃策略」。资源的归属、失败后的状态和释放时机须写入实现说明。

## 首版完成条件

提交最小调用示例，独立运行[验收用例](ACCEPTANCE.md)，记录 K 编译器版本、平台和失败输出。完成后在主仓库更新成熟度。
