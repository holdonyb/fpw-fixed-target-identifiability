# 主定理审计与可证明修订

日期：2026-12-25（Asia/Shanghai）

## 1. 研究稿中的原量词

`paper/fixed-target.zh.tex` 的定理 `main` 量词是

1. 固定任意 `k > 0`。
2. 固定任意目标 `D_*`，其中 `D_*` 是有限个非空、有界、正则实解析 Jordan 域的并，
   各分量闭包两两不交，并且外部连通。
3. 对每个 `s > 0`，定义
   `B_k(D_*) = { θ : 存在 D ≠ D_* 且 F_D(·; θ) = F_{D_*}(·; θ) }`。
4. 断言 `H^s(B_k(D_*)) = 0`，因而 `dim_H B_k(D_*) = 0`。
   竞争者 `D` 可以依赖 `θ`，候选类没有预先的组件数、位置、尺度或解析半径上界。

论文末尾再把 Hausdorff 零测结论转成方向分布下的几乎处处唯一性，并要求该分布对弧长绝对连续。

## 2. 当前证据能支持什么

该研究稿和 `paper/review.zh.md` 是同一研究链的内部自审。它们没有给出 Lean 中的
Helmholtz 外问题、解析延拓、共同复参数族、Hausdorff 投影估计或碰撞集合的有限性证明。
因此原定理不能在当前仓库中标为“无条件机器证明”。`FPW/Core.lean` 和
`FPW/Probability.lean` 只提供逻辑与测度接口。

`MAIN_THEOREM_AUDIT.md` 不把内部自审的“没有发现缺口”当作独立证明，也不把数值诊断当作
全称定理证据。

## 3. 最小严格反例：接口本身不能推出主定理

`FPW/Counterexample.lean` 定义了 `constantFarFieldModel`。

- 方向空间是 `ℝ`，方向测度是 Lebesgue `volume`，所以每个单点测度为零。
- `farField D θ = 0` 对所有障碍 `D` 和方向 `θ` 都成立。
- `constant_collisionSet_eq_univ` 证明每个碰撞集合都是 `Set.univ`。
- `constant_fixedTargetFailureSet_eq_univ` 证明任意目标的失败集都是 `Set.univ`。
- `constant_not_fixedPairAlmostSure`、`constant_not_fixedTargetAlmostSure` 和
  `constant_not_allClassInjective` 由 Lean 内核检查。

这是一个有意的非物理模型。它没有声称存在相应的声软散射场，因而不是对物理 PDE
主张的反例。它严格反驳的是另一种更强、也不成立的说法，即“无原子方向测度和任意
`farField` 接口自动给出固定目标主定理”。从抽象接口到物理结论之间必须加入 analytic bridge。

## 4. 现有物理反例的范围

`FPW_PROBES_20261208/PI528_lean_counterexample.md` 形式化了

`∀ k > 0, ∀ d, ∃ D, E, s, F`，其中两个不同的有限多分量声软障碍在该固定 `(k,d)`
下有相同的平面波和全角复远场。它允许公共组件，并且 `D,E` 可以随 `d` 变化。

这严格否定允许任意有限公共组件时的“每个固定方向全类单射”主张。它没有直接否定
固定一个 `D_*` 后的 Hausdorff 零维断言，因为该断言允许竞争者随方向变化，并没有一个
固定目标在所有方向上被同一个竞争者碰撞。

## 5. 可数候选库的机器证明及其前提

本仓库把主定理修订为以下明确的接口命题。令 `M : ExperimentModel`，`C : Set Obstacle`，
`D ∈ C`。假设

```text
C.Countable
∀ D₁ ∈ C, ∀ D₂ ∈ C, D₁ ≠ D₂ →
  M.directionMeasure (collisionSet M D₁ D₂) = 0.
```

则 `FPW/Probability.lean` 中的
`fixedTargetUniqueOn_ae_of_countable_library` 证明

```text
∀ᵐ θ ∂ M.directionMeasure,
  ∀ D' ∈ C, M.farField D' θ = M.farField D θ → D' = D.
```

这是 Lean 已检查的条件推论，逐对假设出现在定理类型中。若每个碰撞集合有限，
`fixedPair_of_finite_collision` 可在无原子测度下提供上面的零测假设。
`FPW/Hausdorff.lean` 现在还证明了一个真正闭合的桥接版本：在可数候选库中，若每个库内
逐对碰撞集合有限，则 `libraryFailureSet` 可数，从而其 Hausdorff 维数为零；
`{θ | ¬ fixedTargetUniqueOn M library D θ}` 是该失败集的子集，因而同样具有维数零。
这一定理的所有量词和有限性条件都出现在 Lean 类型中。有限碰撞性的 PDE 来源、PDE 解的
存在性以及不可数候选类的 Hausdorff 维数零仍然需要外部分析另证，不能从 `ExperimentModel`
字段自动得到。

进一步，`DirectionMeasureAbsolutelyContinuousToHausdorff M d` 明确表达方向测度对
`d`-维 Hausdorff 测度绝对连续。若 `0 < d`，则 `dimH = 0` 通过 Mathlib 的
`measure_zero_of_dimH_lt` 给出方向测度零，`fixedTargetUniqueOn_ae_of_finite_collisions_of_hausdorff_ac`
遂推出几乎处处受限唯一性。这里的绝对连续性仍是接口假设，尚未从物理方向分布自动推导。

因此当前仓库的结论分层如下：

| 结论 | 状态 |
|---|---|
| 可数候选库的逐对零测碰撞推出固定目标 AE 唯一性 | Lean 已证明 |
| 可数候选库逐对有限碰撞推出失败集 Hausdorff 维数零 | Lean 已证明 |
| 无原子测度本身推出唯一性 | `Counterexample.lean` 严格否定 |
| 声软 PDE 对全部正则有限多分量类的碰撞集合有限 | 研究稿主张，未形式化 |
| 原稿的不可数候选类 Hausdorff 零维主定理 | 当前未证明，不能标为无条件完成 |
| PI528 的固定方向全类非唯一性 | 已有独立 Lean 反例，范围不等同于上项 |

若要恢复原稿的 Hausdorff 主定理，最低限度需要把“固定目标到不可数候选类的 analytic
bridge”作为独立定理加入，包括共同复参数族、投影零维估计以及全部正则性和出射条件。
在这些结果进入 Lean 之前，本仓库不把原稿定理称为已完成的无条件形式化。
