# 有限域契约验证

- 实现提交 `12ef29f8e15b6e295217e03ecf302aa814b2f227`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为HMAC-SHA256 支持一次与分段计算、全长 32 字节标签验证。拒绝其他名称和截断标签，完成后重置状态。对照 https://www.rfc-editor.org/rfc/rfc4231 。不提供密钥托管，不保证编译后恒定时序或内存安全擦除。
- [独立判据及枚举](model.k) 生成 240 个观察值，期望为真的有 120 个，为假的有 120 个。
- 输入边界为八种消息长度与五种密钥长度、三种分段位置及有效和错误算法名。用 Python hmac.digest 的独立固定向量逐字节检查。另测 RFC 4231 用例 1、逐字节修改标签、短标签、失败后继续及重复结束。
- 契约文件 SHA-256 为 `26e75cb3dc74373e2c74c6e81477fed32b5cd566ed22218b3f4f8921d151d160`。

## 结果

```text
states: 479 generated, 240 distinct, 0 left on queue, depth 2
actions (times enabled): Done=239 Evaluate=239
VERDICT: PASS
states: 481 generated, 241 distinct, 0 left on queue, depth 2
actions (times enabled): Done=240 Evaluate=240
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `keybuf[i] ^= 54;` 改为 `keybuf[i] ^= 55;` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
