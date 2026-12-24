# Fixed-target almost-sure identifiability

This repository contains the research manuscript on fixed-target
identifiability for single-plane-wave inverse acoustic scattering.

## Contents

- [Chinese manuscript PDF](paper/fixed-target.zh.pdf)
- [Chinese LaTeX source](paper/fixed-target.zh.tex)
- [Internal review record](paper/review.zh.md)
- [Formalization status](FORMALIZATION_STATUS.md)

The manuscript studies a fixed sound-soft obstacle in two dimensions. The
competing obstacle may depend on the incident direction. Under the stated
finite real-analytic multi-component class, the manuscript claims that the
exceptional incident directions have Hausdorff dimension zero.

## Verification boundary

This is an analytic research manuscript. It currently has no dedicated Lean 4
formalization and no external peer review. The earlier exact nonuniqueness
formalizations in [fpw-two-walls](https://github.com/holdonyb/fpw-two-walls)
and [fpw-rotating-walls](https://github.com/holdonyb/fpw-rotating-walls) do not
automatically verify this theorem.

The manuscript does not settle the general single-connected-component
Schiffer problem.
