# 有限域契约验证

- 实现提交 `97aff8ce68e922651e03c5104b520fb44d72985d`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 读取普通 Git 仓库 HEAD、松散分支或 packed-refs，支持 SHA-1、SHA-256 和分离头。未支持 worktree 指针、对象遍历、重命名或合并分析。
- [独立判据及枚举](model.k) 生成 132 个观察值，期望为真的有 2 个，为假的有 130 个。
- 输入边界为分离头长度 0 至 65 与十六进制破坏，检查错误不覆盖旧值。
- 契约文件 SHA-256 为 `c1dff04cc2e719fe8ffec45c98c6d3428c1e7a71b18200eb223f4bfb9c081d4a`。

## 结果

```text
states: 263 generated, 132 distinct, 0 left on queue, depth 2
actions (times enabled): Done=131 Evaluate=131
VERDICT: PASS
states: 265 generated, 133 distinct, 0 left on queue, depth 2
actions (times enabled): Done=132 Evaluate=132
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if s.len != 40 && s.len != 64 { return false; } for c in s { if ascii::hex_value(c) < 0 { return false; } } return true;` 改为 `    if s.len != 41 && s.len != 64 { return false; } for c in s { if ascii::hex_value(c) < 0 { return false; } } return true;` 后，第 40 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
