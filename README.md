# k-digest-hmac

K0306 · 带密钥摘要 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

HMAC-SHA256 支持一次与分段计算、全长 32 字节标签验证。拒绝其他名称和截断标签，完成后重置状态。对照 https://www.rfc-editor.org/rfc/rfc4231 。不提供密钥托管，不保证编译后恒定时序或内存安全擦除。

## 使用与验证

在消费项目运行 `k add kense-labs/k-digest-hmac` 和 `k lock`，然后在源码中使用 `import digest_hmac;`。

[实现](digest_hmac.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

八种消息长度与五种密钥长度、三种分段位置及有效和错误算法名。用 Python hmac.digest 的独立固定向量逐字节检查。另测 RFC 4231 用例 1、逐字节修改标签、短标签、失败后继续及重复结束。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
