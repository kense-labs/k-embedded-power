# k-embedded-power

K1158 · 低功耗模式选择 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

MCU 低功耗模式选择器，根据唤醒延迟预算与活跃 DMA 约束在 Active/Sleep/Stop/Standby 间选择最深安全节能态。

## 架构与安装

根门面 [`embedded_power.k`](embedded_power.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_power;`：

```sh
k add kense-labs/k-embedded-power --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_power.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：唤醒延迟预算（微秒）与 DMA 活跃态组合共 32 组低功耗模式选择。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
