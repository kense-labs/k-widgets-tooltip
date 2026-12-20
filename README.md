# k-widgets-tooltip

K1228 · 悬浮信息 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

悬浮提示框位置与延迟显示计算器，在锚点上方优先展示并在视口顶部空间不足时自动切至下方。

## 架构与安装

根门面 [`widgets_tooltip.k`](widgets_tooltip.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import widgets_tooltip;`：

```sh
k add kense-labs/k-widgets-tooltip --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](widgets_tooltip.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：锚点坐标、提示框尺寸、视口大小与悬停延迟共 48 组悬浮定位验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
