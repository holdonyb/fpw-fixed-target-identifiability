# Identifying a fixed sound-soft obstacle with one plane wave

[Chinese manuscript, 18 pages](paper/fixed-target.zh.pdf) · [LaTeX](paper/fixed-target.zh.tex) · [中文说明](README.zh.md)

Fix a positive wavenumber and one planar target **before** choosing the incident direction. The obstacle is a finite union of bounded regular real-analytic Jordan domains, with disjoint closures and connected exterior. A rival can depend on the direction and need not have the same number of components. Equality of the measurements means equality of the full complex far field in $L^2(S^1)$ in fixed coordinates.

## Result in the manuscript

Let $B$ be the directions at which some distinct rival gives the same data. The analytical proof in Sections 2–6 gives a countable union of compact sets of finite Hausdorff measure for the gauge $h(t)=1/\log(1/t)$ near zero. In particular, $B$ has Hausdorff dimension zero. An incident direction sampled from any distribution absolutely continuous with respect to arc length, or from one of finite logarithmic energy, identifies this fixed target almost surely.

* The directions with a rival protruding beyond the target closure form an at most countable set. This includes all distinct rivals of at least the target area.
* For a disk target there are no exceptional directions. Rotational covariance would propagate a single exception to the entire circle.
* The set of collision pairs decomposes into countably many compact Hölder graphs over direction sets. Both these graphs and their projections to the rivals have finite $h$-measure piece by piece. The obstacle metric adds the Hausdorff distance of closures and the area of the symmetric difference. Each fixed direction has at most countably many rivals for this target.

The paper does not establish countability of the entire exceptional set, a common good direction for all targets, or stability under noise. The analytical proof has undergone internal cross-checking. It has no external peer-review status.

## Machine checks

[FPW/Library.lean](FPW/Library.lean) proves the countable-library implication for arbitrary types. It also constructs an uncountable example with finite pairwise collisions and a rival at every direction. This example concerns abstract response functions. The manuscript uses additional properties of the physical PDE to deal with the uncountable class.

With Lean 4.31.0, the pinned mathlib dependencies and their compiled cache, run [verify.ps1](verify.ps1) from PowerShell. It builds and checks all six sources and calls [replay-clean.ps1](replay-clean.ps1) to recompile into a new directory with one worker. The Lean proofs cover the stated logical, measure-theoretic and noise implications. **The uncountable scattering theorem has an analytical proof only.**

[Proof audit](MAIN_THEOREM_AUDIT.md) · [Internal checks](paper/review.zh.md) · [Formalization scope](FORMALIZATION_STATUS.md) · [Verification log](VERIFICATION_LOG.md)
