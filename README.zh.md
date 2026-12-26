# 固定目标的几乎必然可辨识性

本仓库收录单平面波逆声散射中固定目标可辨识性的研究稿。

## 文件

- [中文论文 PDF](paper/fixed-target.zh.pdf)
- [中文 LaTeX 源稿](paper/fixed-target.zh.tex)
- [内部复核记录](paper/review.zh.md)
- [形式化状态](FORMALIZATION_STATUS.md)
- [主定理审计与可证明修订](MAIN_THEOREM_AUDIT.md)
- [Lean 验证脚本](verify.ps1)
- [单线程 clean replay](replay-clean.ps1)

文章研究二维固定声软障碍物。竞争障碍可以随入射方向选择。撤回早期自审对不可数物理类零维结论的背书，该结论仍待证明。可数候选库的结果保留逐对碰撞集的相应假设。

## 验证边界

仓库现在包含 Lean 4 的抽象逻辑与测度接口。它形式化了无原子方向测度下有限碰撞集的零测度、可数候选库中的逐对几乎必然分离到固定目标唯一性，以及有限噪声歧义概率受近碰撞概率控制。`FPW/Hausdorff.lean` 进一步证明可数候选库且逐对碰撞集合有限时，固定目标失败集可数并具有 Hausdorff 维数零，受限唯一性的坏集也归入该失败集。它还定义方向测度对指定正维 Hausdorff 测度的绝对连续接口，并由此推出几乎处处受限唯一性。`FPW/Counterexample.lean` 还给出一个所有障碍远场相同的模型，证明无原子方向测度单独不足以推出固定目标唯一性。使用 Lean 4.31.0 环境运行 `./verify.ps1` 可以重放构建、五个源文件的直接检查和源码扫描。

Lean 接口没有形式化 Helmholtz 偏微分方程、解析延拓、碰撞集合有限性的 PDE 来源、不可数候选类的 Hausdorff 维数论证或散射假设的存在性。`FPW/Counterexample.lean` 给出一个经过内核检查的非物理常值响应模型，说明无原子测度本身不能替代这条解析桥接。仓库也没有外部同行评审。较早的精确非唯一性形式化项目 [fpw-two-walls](https://github.com/holdonyb/fpw-two-walls) 和 [fpw-rotating-walls](https://github.com/holdonyb/fpw-rotating-walls) 不自动覆盖本定理。

`replay-clean.ps1` 会在全新的 `.lake/replay-clean` 目录中逐个编译五个模块，并把每个 Lean 进程限制为一个线程，适合修复过中断的共享 Mathlib 缓存后复核。

文章没有解决一般单连通障碍物的 Schiffer 问题。
