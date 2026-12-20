# Stage B · 2026-12-20 · 当前交接

一般问题尚未解决。此前的独立交接保留在 HANDOFF_20261220.md，其中环境与待验证信息已由本页更新。

已从 Windows 原仓库 850bbdc 核对历史、阶段 B 记录、REVISED、CERTIFICATES 和 Threshold。未跟踪的 cayley.py 保持原样。本目录各文件与上级同名文件独立。

## 已核验的边界

- [Sign811.lean](../Sign811.lean) 在 Lean 4.36 内核中验证五点图的 1024 个符号输入。allMasks 不依赖公理，signBound 仅依赖 propext 和 Quot.sound。lake build 32 项通过。核验的是以边掩码表示的整数不等式，反演公式到核谱的桥接仍属纸面证明。
- Python 3.14.5 重放 check、signs、latin、examples、hyperplanes，五份输出均逐项匹配。Class 3 的 60 个模型为 P5，固定首色 32 条有向闭游走，距最近割族两次互补交换。
- [三步核](THREE.md) → [符号反演](RIGIDITY.md) → [几何平均推广](GEOMETRIC.md) 给出零彩虹图子达到互补柯西等号时的割刚性。[稳定性](STABILITY.md) 处理有序算术平均 R ≤ 1 + 10^(-100000)。[能量区间](WINDOW.md) 解释为何不能直接假定 R ≤ 1。
- [阿贝尔差核](ABELIAN.md) 给出覆盖原 CAYLEY.md 中剩余 6 倍数阶商群的独立纸面证明，另有[紧群扩展](COMPACT.md)。[传递群](TRANSITIVE.md) 结合 [矩阵块界](ODD.md) 得到逐色保色群传递、顶点总数 N > 11664 的有限结论。
- 局部提升可查 [单根模板](ROOT.md)、[支撑饱和](SUPPORT.md)、[四个固定颜色](FOUR.md)。最后一篇给出纯行分支和混合行的必要约束，尚缺混合行消除。

## 下一步

上级 Threshold.lean 的 OneThreshold 要求在充分大的有限反例中找到三色并图，使有序三角形计数满足 10^30 t ≤ n^3，其中顶点总数为 6n+1。该命题仍缺证明。上述 R、G、Q 都不是这个阈值。优先检查中间能量的非割候选，或证明它们至少有一个三色并图的极限三角形密度严格小于 10^(-30)/216。另需继续把算子主链移入 Lean。不要把有限分类或子类结论写成一般解答。
