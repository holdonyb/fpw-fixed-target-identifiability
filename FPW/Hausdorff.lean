import FPW.Probability
import Mathlib.Topology.MetricSpace.HausdorffDimension

namespace FPW
open Set MeasureTheory
open scoped MeasureTheory ENNReal NNReal Topology

/-- The direction measure is absolutely continuous with respect to a specified Hausdorff measure. -/
def DirectionMeasureAbsolutelyContinuousToHausdorff
    (M : ExperimentModel) (d : ℝ≥0) : Prop :=
  M.directionMeasure ≪ Measure.hausdorffMeasure d

/-- The fixed-target failure set is countable when every pairwise collision set is finite. -/
lemma fixedTargetFailureSet_countable_of_finite_collisions
    (M : ExperimentModel) (D : Obstacle)
    (hfinite : ∀ D', D' ≠ D → (collisionSet M D D').Finite) :
    (fixedTargetFailureSet M D).Countable := by
  unfold fixedTargetFailureSet
  apply Set.countable_iUnion
  intro i
  exact (hfinite i.1 i.2).countable

/-- A countable candidate library with finite pairwise collisions has a countable failure set. -/
lemma libraryFailureSet_countable_of_finite_collisions
    (M : ExperimentModel) (library : Set Obstacle) (_hcount : library.Countable)
    (hfinite : ∀ ⦃D₁ D₂⦄, D₁ ∈ library → D₂ ∈ library → D₁ ≠ D₂ →
      (collisionSet M D₁ D₂).Finite)
    (D : Obstacle) (hD : D ∈ library) :
    (libraryFailureSet M library D).Countable := by
  unfold libraryFailureSet
  apply Set.countable_iUnion
  intro i
  exact (hfinite hD i.2.1 (Ne.symm i.2.2)).countable

/-- Countable failure sets have Hausdorff dimension zero. -/
lemma fixedTargetFailureSet_dimH_zero_of_finite_collisions
    (M : ExperimentModel) (D : Obstacle)
    (hfinite : ∀ D', D' ≠ D → (collisionSet M D D').Finite) :
    dimH (fixedTargetFailureSet M D) = 0 := by
  exact (fixedTargetFailureSet_countable_of_finite_collisions M D hfinite).dimH_zero

/-- The library-restricted failure set has Hausdorff dimension zero. -/
lemma libraryFailureSet_dimH_zero_of_finite_collisions
    (M : ExperimentModel) (library : Set Obstacle) (hcount : library.Countable)
    (hfinite : ∀ ⦃D₁ D₂⦄, D₁ ∈ library → D₂ ∈ library → D₁ ≠ D₂ →
      (collisionSet M D₁ D₂).Finite)
    (D : Obstacle) (hD : D ∈ library) :
    dimH (libraryFailureSet M library D) = 0 := by
  exact (libraryFailureSet_countable_of_finite_collisions M library hcount hfinite D hD).dimH_zero

/-- The bad directions for restricted uniqueness lie inside the failure set. -/
lemma fixedTargetUniqueOn_bad_subset_libraryFailureSet
    (M : ExperimentModel) (library : Set Obstacle) (D : Obstacle) :
    {θ | ¬ fixedTargetUniqueOn M library D θ} ⊆ libraryFailureSet M library D := by
  intro θ hbad
  by_contra hθ
  exact hbad (fixedTargetUniqueOn_of_not_libraryFailure M library D θ hθ)

/-- Under finite pairwise collisions, the bad set has Hausdorff dimension zero. -/
lemma fixedTargetUniqueOn_bad_dimH_zero_of_finite_collisions
    (M : ExperimentModel) (library : Set Obstacle) (hcount : library.Countable)
    (hfinite : ∀ ⦃D₁ D₂⦄, D₁ ∈ library → D₂ ∈ library → D₁ ≠ D₂ →
      (collisionSet M D₁ D₂).Finite)
    (D : Obstacle) (hD : D ∈ library) :
    dimH {θ | ¬ fixedTargetUniqueOn M library D θ} = 0 := by
  apply le_antisymm
  · exact (dimH_mono (fixedTargetUniqueOn_bad_subset_libraryFailureSet M library D)).trans_eq
      (libraryFailureSet_dimH_zero_of_finite_collisions M library hcount hfinite D hD)
  · exact bot_le

/-- A zero-dimensional set is null for the direction measure under the Hausdorff AC interface. -/
lemma directionMeasure_zero_of_dimH_zero_of_hausdorff_ac
    (M : ExperimentModel) {s : Set Direction} {d : ℝ≥0} (hd : 0 < d)
    (hac : DirectionMeasureAbsolutelyContinuousToHausdorff M d)
    (hdim : dimH s = 0) : M.directionMeasure s = 0 := by
  apply measure_zero_of_dimH_lt hac
  rw [hdim]
  exact_mod_cast hd

/-- Finite pairwise collisions yield almost-sure restricted uniqueness whenever the direction
measure is absolutely continuous with respect to any positive-dimensional Hausdorff measure. -/
lemma fixedTargetUniqueOn_ae_of_finite_collisions_of_hausdorff_ac
    (M : ExperimentModel) (library : Set Obstacle) (hcount : library.Countable)
    (hfinite : ∀ ⦃D₁ D₂⦄, D₁ ∈ library → D₂ ∈ library → D₁ ≠ D₂ →
      (collisionSet M D₁ D₂).Finite)
    (D : Obstacle) (hD : D ∈ library) {d : ℝ≥0} (hd : 0 < d)
    (hac : DirectionMeasureAbsolutelyContinuousToHausdorff M d) :
    ∀ᵐ θ ∂M.directionMeasure, fixedTargetUniqueOn M library D θ := by
  rw [ae_iff]
  apply directionMeasure_zero_of_dimH_zero_of_hausdorff_ac M hd hac
  exact fixedTargetUniqueOn_bad_dimH_zero_of_finite_collisions M library hcount hfinite D hD

end FPW
