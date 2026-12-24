import FPW.Probability

namespace FPW
open Set MeasureTheory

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

#print axioms fixedPair_of_finite_collision
#print axioms pairwiseAlmostSure_implies_fixedTargetAlmostSure
#print axioms fixedTargetUnique_of_not_failure
#print axioms nearCollisionProbability_mono

end FPW
