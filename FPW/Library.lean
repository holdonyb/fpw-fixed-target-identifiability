import FPW.Probability
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
Countable libraries with an arbitrary response space, and a stress test
of the passage from pairwise claims to arbitrary competitors.
-/

namespace FPW.Library
open Set MeasureTheory
universe u v w

/-- Appendix C with arbitrary directions, candidate type and data type.
    The measure need not be a probability or atomless. -/
theorem libraryNull {Ω : Type u} [MeasurableSpace Ω] {C : Type v} {Y : Type w}
    (μ : Measure Ω) (f : C → Ω → Y) (L : Set C) (hc : L.Countable)
    (hp : ∀ a ∈ L, ∀ b ∈ L, a ≠ b → μ {x | f a x = f b x} = 0)
    (d : C) (hd : d ∈ L) :
    μ {x | ∃ c ∈ L, c ≠ d ∧ f c x = f d x} = 0 := by
  let J := {c : C | c ∈ L ∧ c ≠ d}
  have hJ : J.Countable := hc.mono fun _ h => h.1
  letI : Countable J := hJ.to_subtype
  have hu : μ (⋃ i : J, {x | f i.1 x = f d x}) = 0 :=
    measure_iUnion_null fun i => hp i.1 i.property.1 d hd i.property.2
  apply measure_mono_null _ hu
  rintro x ⟨c, hcL, hcd, hdata⟩
  exact mem_iUnion.mpr ⟨⟨c, hcL, hcd⟩, hdata⟩

theorem libraryAE {Ω : Type u} [MeasurableSpace Ω] {C : Type v} {Y : Type w}
    (μ : Measure Ω) (f : C → Ω → Y) (L : Set C) (hc : L.Countable)
    (hp : ∀ a ∈ L, ∀ b ∈ L, a ≠ b → μ {x | f a x = f b x} = 0)
    (d : C) (hd : d ∈ L) :
    ∀ᵐ x ∂μ, ∀ c ∈ L, f c x = f d x → c = d := by
  rw [ae_iff]
  apply measure_mono_null _ (libraryNull μ f L hc hp d hd)
  intro x hbad
  by_contra h
  apply hbad
  intro c hcL hdata
  by_contra hne
  exact h ⟨c, hcL, hne, hdata⟩

/-- For a single countable library the exceptional null set can be chosen
simultaneously for every candidate. -/
theorem libraryInjOn {Ω : Type u} [MeasurableSpace Ω] {C : Type v} {Y : Type w}
    (μ : Measure Ω) (f : C → Ω → Y) (L : Set C) (hc : L.Countable)
    (hp : ∀ a ∈ L, ∀ b ∈ L, a ≠ b → μ {x | f a x = f b x} = 0) :
    ∀ᵐ x ∂μ, Set.InjOn (fun a => f a x) L := by
  letI : Countable L := hc.to_subtype
  have h : ∀ᵐ x ∂μ, ∀ d : L, ∀ c ∈ L, f c x = f d x → c = d.val :=
    ae_all_iff.mpr fun d => libraryAE μ f L hc hp d d.property
  filter_upwards [h] with x hx a ha b hb he
  exact hx ⟨b,hb⟩ a ha he

/-- Logical stress test outside the PDE setting. Each rival has at most one
    collision with any other candidate. Every direction has a rival to the fixed candidate `none`. -/
def response : Option ℝ → ℝ → ℝ
  | none, _ => 0
  | some c, x => x - c

theorem finitePairs (a b : Option ℝ) (hab : a ≠ b) :
    {x : ℝ | response a x = response b x}.Finite := by
  cases a with
  | none =>
    cases b with
    | none => exact False.elim (hab rfl)
    | some d =>
      apply (Set.finite_singleton d).subset
      intro x h
      exact sub_eq_zero.mp (Eq.symm h)
  | some c =>
    cases b with
    | none =>
      apply (Set.finite_singleton c).subset
      intro x h
      exact sub_eq_zero.mp h
    | some d =>
      apply (Set.finite_empty).subset
      intro x h
      have hx : x - c = x - d := h
      have hcd : c = d := sub_right_inj.mp hx
      exact False.elim (hab (congrArg some hcd))

theorem failureEverywhere :
    {x : ℝ | ∃ c : Option ℝ, c ≠ none ∧ response c x = response none x} = Set.univ := by
  apply Set.eq_univ_of_forall
  intro x
  exact ⟨some x, by simp, sub_self x⟩

theorem pairwiseNull (a b : Option ℝ) (hab : a ≠ b) :
    volume {x : ℝ | response a x = response b x} = 0 :=
  (finitePairs a b hab).countable.measure_zero volume

theorem fixedFailurePositive :
    volume {x : ℝ | ∃ c : Option ℝ, c ≠ none ∧ response c x = response none x} ≠ 0 := by
  rw [failureEverywhere]
  simp

end FPW.Library
