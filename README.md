# Fixed-target almost-sure identifiability

This repository contains the research manuscript on fixed-target
identifiability for single-plane-wave inverse acoustic scattering.

## Contents

- [Chinese manuscript PDF](paper/fixed-target.zh.pdf)
- [Chinese LaTeX source](paper/fixed-target.zh.tex)
- [Internal review record](paper/review.zh.md)
- [Formalization status](FORMALIZATION_STATUS.md)
- [Main theorem audit and corrected statement](MAIN_THEOREM_AUDIT.md)
- [Lean verification script](verify.ps1)
- [Sequential clean replay](replay-clean.ps1)

The manuscript studies a fixed sound-soft obstacle in two dimensions. The
competing obstacle may depend on the incident direction. The claim of
Hausdorff dimension zero for the uncountable physical class remains open.
The earlier internal endorsement of that claim is withdrawn. The countable
library result below retains its pairwise hypotheses.

## Verification boundary

The repository includes a Lean 4 formalization of the abstract logical and
measure-theoretic interface. It proves finite collision sets are null under an
atomless direction measure, lifts pairwise almost-sure separation to a fixed
target over a countable library, and bounds finite-noise ambiguity by a
near-collision probability. `FPW/Hausdorff.lean` additionally proves that a
countable library with finite pairwise collision sets has a countable failure
set and therefore Hausdorff dimension zero, including the restricted
uniqueness bad set. It also defines an explicit absolute-continuity interface
from the direction measure to a positive-dimensional Hausdorff measure and
derives almost-everywhere restricted uniqueness. Run `./verify.ps1` in a Lean
4.31.0 environment to replay
the build and direct source checks. `replay-clean.ps1` compiles the five
modules sequentially into a fresh `.lake/replay-clean` directory with one Lean
thread per process, which is useful when a shared Mathlib cache was previously
interrupted.

The Lean interface does not formalize the Helmholtz PDE, analytic continuation,
the PDE proof of finite collision sets, the uncountable-class
Hausdorff-dimension argument, or the existence of the scattering hypotheses.
`FPW/Counterexample.lean` gives a checked non-physical constant-response model,
showing that atomlessness alone cannot replace that analytic bridge. There is
also no external peer review. Earlier exact nonuniqueness formalizations in
[fpw-two-walls](https://github.com/holdonyb/fpw-two-walls) and
[fpw-rotating-walls](https://github.com/holdonyb/fpw-rotating-walls) do not
automatically verify this theorem.

The manuscript does not settle the general single-connected-component
Schiffer problem.
