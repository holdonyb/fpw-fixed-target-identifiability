import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.Measure.Decomposition.Lebesgue
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Data.Set.Countable

namespace FPW
open Set MeasureTheory

abbrev Direction := ℝ
abbrev Wavenumber := ℝ
abbrev Obstacle := ℕ
abbrev FarField := ℝ

structure ExperimentModel where
  directionMeasure : Measure Direction
  directionAtomless : ∀ θ : Direction, directionMeasure {θ} = 0
  farField : Obstacle → Direction → FarField


def collisionSet (M : ExperimentModel) (D₁ D₂ : Obstacle) : Set Direction :=
  {θ | M.farField D₁ θ = M.farField D₂ θ}

def fixedPairAlmostSure (M : ExperimentModel) (D₁ D₂ : Obstacle) : Prop :=
  M.directionMeasure (collisionSet M D₁ D₂) = 0

def fixedTargetUnique (M : ExperimentModel) (D : Obstacle) (θ : Direction) : Prop :=
  ∀ D', M.farField D' θ = M.farField D θ → D' = D

def allClassInjective (M : ExperimentModel) (θ : Direction) : Prop :=
  Function.Injective (M.farField · θ)

def candidateLibraryInjective (M : ExperimentModel) (library : Set Obstacle) (θ : Direction) : Prop :=
  Set.InjOn (M.farField · θ) library

lemma collisionSet_eq (M : ExperimentModel) (D₁ D₂ : Obstacle) :
    collisionSet M D₁ D₂ = {θ | M.farField D₁ θ = M.farField D₂ θ} := rfl

lemma finite_set_measure_zero {α : Type} [MeasurableSpace α] (μ : Measure α)
    (h_atom : ∀ x : α, μ {x} = 0) {s : Set α} (hs : s.Finite) : μ s = 0 := by
  refine Set.Finite.induction_on s hs ?_ ?_
  · simp
  · intro x s hx hfin ih
    rw [Set.insert_eq]
    exact measure_union_null (h_atom x) ih

lemma fixedPair_of_finite_collision (M : ExperimentModel) (D₁ D₂ : Obstacle)
    (hfinite : (collisionSet M D₁ D₂).Finite) : fixedPairAlmostSure M D₁ D₂ := by
  exact finite_set_measure_zero M.directionMeasure M.directionAtomless hfinite

lemma allClassInjective_implies_fixedTarget
    (M : ExperimentModel) (θ : Direction) (h : allClassInjective M θ) (D : Obstacle) :
    fixedTargetUnique M D θ := by
  intro D' hdata
  exact h hdata

lemma allClassInjective_iff_fixedTargetUnique
    (M : ExperimentModel) (θ : Direction) :
    allClassInjective M θ ↔ ∀ D : Obstacle, fixedTargetUnique M D θ := by
  constructor
  · intro h D
    exact allClassInjective_implies_fixedTarget M θ h D
  · intro h D₁ D₂ hdata
    exact h D₂ D₁ hdata

lemma candidateLibrary_injective_iff_pairwise
    (M : ExperimentModel) (library : Set Obstacle) (θ : Direction) :
    candidateLibraryInjective M library θ ↔
      ∀ ⦃D₁ D₂⦄, D₁ ∈ library → D₂ ∈ library →
        M.farField D₁ θ = M.farField D₂ θ → D₁ = D₂ := by
  constructor
  · intro h D₁ D₂ h₁ h₂ hdata
    exact h h₁ h₂ hdata
  · intro h D₁ h₁ D₂ h₂ hdata
    exact h h₁ h₂ hdata

end FPW
