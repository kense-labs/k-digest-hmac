# k-digest-hmac

K0306 · 带密钥摘要 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

HMAC-SHA256 支持一次与分段计算、全长 32 字节标签验证。拒绝其他名称和截断标签，完成后重置状态。对照 https://www.rfc-editor.org/rfc/rfc4231 。不提供密钥托管，不保证编译后恒定时序或内存安全擦除。

## 架构与安装

根门面 [`digest_hmac.k`](digest_hmac.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import digest_hmac;`：

```sh
k add kense-labs/k-digest-hmac --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](digest_hmac.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：八种消息长度与五种密钥长度、三种分段位置及有效和错误算法名。用 Python hmac.digest 的独立固定向量逐字节检查。另测 RFC 4231 用例 1、逐字节修改标签、短标签、失败后继续及重复结束。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
