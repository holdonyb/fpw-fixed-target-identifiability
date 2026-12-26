# 形式化与复核状态

2026 年 12 月 26 日修订。论文及早期内部复核已统一标明逐对假设。撤回对不可数物理类 Hausdorff 零维已有完整证明的判断。

- 研究稿：`paper/fixed-target.zh.tex`
- 交付 PDF：`paper/fixed-target.zh.pdf`
- 内部复核：`paper/review.zh.md`
- 主定理审计：`MAIN_THEOREM_AUDIT.md`
- Lean 4：`FPW/Core.lean`、`FPW/Probability.lean`、`FPW/Counterexample.lean`、
  `FPW/Hausdorff.lean` 和 `FPW/Tests.lean` 已形成可审计核心模块
- 外部同行评审：尚无
- 当前范围：二维、有限多分量实解析 Jordan 障碍类及论文中列明的其他假设

## 已形式化

- 固定目标、障碍对、远场碰撞集合和无原子方向测度的抽象定义。
- 固定目标唯一性、全类单射和候选库单射的量词区分。
- 有限碰撞集合的零测度引理，以及由全类单射推出固定目标唯一性的逻辑引理。
- `FPW/Probability.lean` 增加可数候选库、固定目标失败集、近碰撞概率单调性和
  噪声重叠蕴含近碰撞、噪声歧义概率上界和几乎处处固定目标唯一性的核心命题，
  `FPW/Counterexample.lean` 给出常值响应反例模型，`FPW/Hausdorff.lean` 证明逐对有限碰撞的
  可数候选库失败集可数且 Hausdorff 维数为零，并把受限唯一性的坏集归入该失败集，
  定义方向测度对指定正维 Hausdorff 测度的绝对连续接口，并由此推出几乎处处受限唯一性，
  `FPW/Tests.lean` 给出抽象模型测试。

## 尚未形式化

二维声软障碍的 Helmholtz 散射解、解析延拓、谱论、碰撞集合有限性的 PDE 来源、整类非唯一性
存在性、旋转对角线构造、不可数候选类的 Hausdorff 维数零和有限精度渐近仍未在 Lean 中证明。
已经形式化的 Hausdorff 结论限于可数候选库且逐对碰撞集合有限这一明确接口假设。
`ExperimentModel` 的 `farField` 和无原子测度条件是接口字段，不是由 PDE 理论自动产生的结论。

源码没有自定义 `axiom` 或 `sorry`。当前工作区已把本仓库的 Lake 依赖链接到同版本
 Lean 4.31.0 的完整 Mathlib 缓存，并完成了 `lake build FPW.Tests`、五个源文件的
直接 replay 以及源码令牌扫描。机器依赖状态和命令记录见 `VERIFICATION_LOG.md`。

已有 Lean 工程对应较早的多分量精确非唯一性构造。它们与本稿使用不同的定义、假设和证明接口。
