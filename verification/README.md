# 有限域契约验证

- 实现提交 `66d2dce68123474e494d6ba12c5923b4c4783ee8`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K SafeTensors 权重容器头校验与张量切片解析器，验证数据偏移不重叠、对齐且不超出载荷长度。
- [独立判据及枚举](model.k) 生成 9 个观察值，期望为真的有 3 个，为假的有 6 个。
- 输入边界为张量起止偏移、数据字节对齐与载荷总长度共 24 组状态。
- 契约文件 SHA-256 为 `e7268ba7d0581288335b33329638bb807ba26f17df18a32c5f2c4903255b4a10`。

## 结果

```text
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ends[i] > payload_bytes {` 改为 `    if ends[i] >= payload_bytes {` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
