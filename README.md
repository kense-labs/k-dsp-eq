# k-dsp-eq

K1568 · 参数均衡器 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 参数均衡器(Parametric EQ)频段校验与增益映射器，强制中心频率严格低于奈奎斯特频率(sr/2)与合法 Q/dB 范围。

## 架构与安装

根门面 [`dsp_eq.k`](dsp_eq.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_eq;`：

```sh
k add kense-labs/k-dsp-eq --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_eq.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：采样率、中心频率(跨奈奎斯特边界)、增益 dB 与 Q 值共 24 组均衡器验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
