# Lean 验证日志

日期：2026-12-25（Asia/Shanghai）

## 已交付

- 本轮新增 `FPW/Hausdorff.lean`。它在无额外公理的前提下证明逐对有限碰撞的可数库失败集
  可数，从而 `dimH = 0`，并证明 `fixedTargetUniqueOn` 的坏集包含于该失败集。
- 本轮先运行 `lake env lean -j 1 FPW/Hausdorff.lean`，随后构建 `FPW/Hausdorff.olean` 并运行
  `lake env lean -j 1 FPW/Tests.lean`，均退出 0。
- 同一模块新增 `DirectionMeasureAbsolutelyContinuousToHausdorff`、
  `directionMeasure_zero_of_dimH_zero_of_hausdorff_ac` 和
  `fixedTargetUniqueOn_ae_of_finite_collisions_of_hausdorff_ac`，测试使用 `d = 1` 的零测方向
  模型验证该接口，Lean axioms 输出仍只有内核基础公理。
- 本轮运行 `./verify.ps1`，输出 `Build completed successfully (2542 jobs)`，五个直接 replay、
  五步 clean replay 和源码令牌扫描均通过，末行是
  `PASS: build, direct replay, and source token scan`。
- `FPW/Core.lean` 定义固定目标碰撞模型、量词关系和有限碰撞零测度核心。
- `FPW/Probability.lean` 增加可数库失败集、近碰撞概率和噪声重叠引理，
  `FPW/Counterexample.lean` 提供常值响应反例模型，`FPW/Hausdorff.lean` 证明逐对有限碰撞的
  可数库失败集可数且 Hausdorff 维数为零，`FPW/Tests.lean` 提供抽象模型例子。
- 源码不含代码级 `sorry` 或 `axiom`。
- 2026-12-25 恢复后，将 `.lake/packages/*` 安全切换到工作区中同版本的完整
  Mathlib 缓存（Lean 4.31.0，Mathlib commit `fabf563a7c95a166b8d7b6efca11c8b4dc9d911f`）。
- 运行 `lake --no-ansi --wfail build FPW.Tests`，结果为 `Build completed successfully`。
- 依次运行 `lake env lean -DautoImplicit=false -DwarningAsError=true` 于
  `FPW/Core.lean`、`FPW/Probability.lean`、`FPW/Counterexample.lean`、`FPW/Hausdorff.lean` 和
  `FPW/Tests.lean`，全部通过。
- `verify.ps1` 检查 Mathlib 缓存、重放五个入口并扫描 Lean 源码中的 `sorry`/`axiom`，全部通过。
- `replay-clean.ps1` 另外在全新的 `.lake/replay-clean` 输出目录中以单模块、单线程顺序编译
  `Core`、`Probability`、`Counterexample`、`Hausdorff` 和 `Tests`，五步均通过。该脚本把全新的输出目录和所有 package
  object roots 写入显式 `LEAN_PATH`，不复用项目的目标 `.olean`，并使用 `lean -j 1`。
  它还先校验 `lake-manifest.json` 中锁定的 Mathlib revision。
- 在脚本改用显式 `elan which lean` 路径并增加逐模块输出文件检查后，连续独立运行 3 次，
  三次均以退出码 0 完成。
- `MAIN_THEOREM_AUDIT.md` 记录了原稿不可数 Hausdorff 主张的精确量词、未形式化的
  analytic bridge、PI528 物理反例的范围，以及 `FPW/Counterexample.lean` 的严格接口反例。
- 本轮恢复后再次运行 `./verify.ps1`，构建、五个源文件的直接 replay、五步 clean replay
  和源码令牌扫描均通过，脚本输出 `PASS: build, direct replay, and source token scan`。
- 论文降级稿使用 `tectonic --outdir paper paper/fixed-target.zh.tex` 成功重建
  `paper/fixed-target.zh.pdf`。XeTeX 仅报告字体配置提示和一处代码行 overfull hbox，未发生编译错误。

## 验证边界

该模块证明的是抽象测度、逻辑和可数库 Hausdorff 桥接。它没有证明 Helmholtz 散射、由 PDE
推出的碰撞集合有限性、整类反例存在性、不可数候选类的 Hausdorff 维数零，或有限精度概率
的渐近阶。`ExperimentModel`
中的 `farField` 和无原子测度条件仍是由外部分析提供的接口假设。
