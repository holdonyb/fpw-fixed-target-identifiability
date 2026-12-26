import FPW.Probability
import FPW.Hausdorff
import FPW.Counterexample
import FPW.Library

namespace FPW
open Set MeasureTheory
open scoped NNReal

noncomputable def zeroModel : ExperimentModel where
  directionMeasure := 0
  directionAtomless := by simp
  farField := fun _ _ => 0

noncomputable def injectiveModel : ExperimentModel where
  directionMeasure := 0
  directionAtomless := by simp
  farField := fun D _ => D

example (D₁ D₂ : Obstacle) : fixedPairAlmostSure zeroModel D₁ D₂ := by
  simp [fixedPairAlmostSure, collisionSet, zeroModel]

example (θ : Direction) (D : Obstacle) : fixedTargetUnique injectiveModel D θ := by
  apply allClassInjective_implies_fixedTarget injectiveModel θ
  intro D₁ D₂ hdata
  simpa [injectiveModel] using hdata

example : pairwiseAlmostSure zeroModel := by
  intro D₁ D₂ _
  simp [fixedPairAlmostSure, collisionSet, zeroModel]

example (D : Obstacle) : fixedTargetAlmostSure zeroModel D := by
  exact pairwiseAlmostSure_implies_fixedTargetAlmostSure zeroModel (by
    intro D₁ D₂ _
    simp [fixedPairAlmostSure, collisionSet, zeroModel]) D

example (D₁ D₂ : Obstacle) (ε δ : ℝ) (hεδ : ε ≤ δ) :
    nearCollisionProbability zeroModel D₁ D₂ ε ≤
      nearCollisionProbability zeroModel D₁ D₂ δ :=
  nearCollisionProbability_mono zeroModel D₁ D₂ hεδ

example (D₁ D₂ : Obstacle) (θ : Direction) (δ : ℝ) (y : FarField)
    (h₁ : dist y (zeroModel.farField D₁ θ) ≤ δ)
    (h₂ : dist y (zeroModel.farField D₂ θ) ≤ δ) :
    θ ∈ nearCollisionSet zeroModel D₁ D₂ (2 * δ) :=
  noise_overlap_implies_nearCollision zeroModel D₁ D₂ θ h₁ h₂

example (D : Obstacle) :
    ∀ᵐ θ ∂zeroModel.directionMeasure,
      fixedTargetUniqueOn zeroModel ({D} : Set Obstacle) D θ := by
  apply fixedTargetUniqueOn_ae_of_countable_library zeroModel ({D} : Set Obstacle)
    (Set.finite_singleton D).countable
  · intro D₁ D₂ h₁ h₂ hne
    simp_all
  · simp

example (D₁ D₂ : Obstacle) (δ : ℝ) :
    noiseAmbiguityProbability zeroModel D₁ D₂ δ ≤
      nearCollisionProbability zeroModel D₁ D₂ (2 * δ) :=
  noiseAmbiguityProbability_le_nearCollisionProbability zeroModel D₁ D₂ δ

lemma injective_collision_finite (D₁ D₂ : Obstacle) (hne : D₁ ≠ D₂) :
    (collisionSet injectiveModel D₁ D₂).Finite := by
  have hcast : (D₁ : ℝ) ≠ (D₂ : ℝ) := by
    exact_mod_cast hne
  have hempty : collisionSet injectiveModel D₁ D₂ = ∅ := by
    ext θ
    simp [collisionSet, injectiveModel, hcast]
  rw [hempty]
  exact Set.finite_empty

example (D : Obstacle) :
    dimH (fixedTargetFailureSet injectiveModel D) = 0 := by
  apply fixedTargetFailureSet_dimH_zero_of_finite_collisions
  intro D' hne
  exact injective_collision_finite D D' (Ne.symm hne)

example (D : Obstacle) :
    dimH {θ | ¬ fixedTargetUniqueOn injectiveModel (Set.univ : Set Obstacle) D θ} = 0 := by
  apply fixedTargetUniqueOn_bad_dimH_zero_of_finite_collisions injectiveModel Set.univ
    Set.countable_univ
  · intro D₁ D₂ _ _ hne
    exact injective_collision_finite D₁ D₂ hne
  · simp

example (D : Obstacle) :
    ∀ᵐ θ ∂injectiveModel.directionMeasure,
      fixedTargetUniqueOn injectiveModel (Set.univ : Set Obstacle) D θ := by
  apply fixedTargetUniqueOn_ae_of_finite_collisions_of_hausdorff_ac injectiveModel Set.univ
    Set.countable_univ (d := (1 : ℝ≥0))
  · intro D₁ D₂ _ _ hne
    exact injective_collision_finite D₁ D₂ hne
  · simp
  · norm_num
  · simp [injectiveModel, DirectionMeasureAbsolutelyContinuousToHausdorff]

#print axioms fixedPair_of_finite_collision
#print axioms pairwiseAlmostSure_implies_fixedTargetAlmostSure
#print axioms fixedTargetUnique_of_not_failure
#print axioms fixedTargetUniqueOn_ae_of_countable_library
#print axioms nearCollisionProbability_mono
#print axioms noiseAmbiguityProbability_le_nearCollisionProbability
#print axioms fixedTargetFailureSet_countable_of_finite_collisions
#print axioms fixedTargetFailureSet_dimH_zero_of_finite_collisions
#print axioms libraryFailureSet_countable_of_finite_collisions
#print axioms fixedTargetUniqueOn_bad_subset_libraryFailureSet
#print axioms fixedTargetUniqueOn_bad_dimH_zero_of_finite_collisions
#print axioms directionMeasure_zero_of_dimH_zero_of_hausdorff_ac
#print axioms fixedTargetUniqueOn_ae_of_finite_collisions_of_hausdorff_ac
#print axioms constant_fixedTargetFailureSet_eq_univ
#print axioms constant_not_fixedPairAlmostSure
#print axioms constant_not_fixedTargetAlmostSure
#print axioms constant_not_allClassInjective

end FPW

#print axioms FPW.Library.libraryNull
#print axioms FPW.Library.libraryAE
#print axioms FPW.Library.libraryInjOn
#print axioms FPW.Library.finitePairs
#print axioms FPW.Library.failureEverywhere
#print axioms FPW.Library.pairwiseNull
#print axioms FPW.Library.fixedFailurePositive
