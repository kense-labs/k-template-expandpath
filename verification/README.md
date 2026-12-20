# 有限域契约验证

- 实现提交 `bd30d87c94dfd61abe64c4c3ffec4077d4f84004`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为安全文件系统路径模板展开器 ({dir}/{name}.{ext})，对每个替换段严格拦截 ..、绝对路径前缀 / 与反斜杠注入。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 1 个，为假的有 15 个。
- 输入边界为覆盖安全段、.. 穿越段、含 / 注入段与未闭合占位符共 32 组样本。
- 契约文件 SHA-256 为 `ccb93989ead29de41579c5eb30dfd263106ba5dce734bd2fd3c88fa8730c650d`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if !template_expandpath_core::is_safe_segment(val) {` 改为 `if !template_expandpath_core::is_safe_segment(val) && false {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
