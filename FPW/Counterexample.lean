import FPW.Probability
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

namespace FPW
open Set MeasureTheory

/-- A deliberately non-physical model showing that atomlessness alone does not
force fixed-target identifiability.  Every obstacle has the same response. -/
noncomputable def constantFarFieldModel : ExperimentModel where
  directionMeasure := volume
  directionAtomless := by
    intro θ
    simp
  farField := fun _ _ => 0

lemma constant_collisionSet_eq_univ (D₁ D₂ : Obstacle) :
    collisionSet constantFarFieldModel D₁ D₂ = Set.univ := by
  ext θ
  simp [collisionSet, constantFarFieldModel]

lemma constant_fixedTargetFailureSet_eq_univ (D : Obstacle) :
    fixedTargetFailureSet constantFarFieldModel D = Set.univ := by
  apply Set.eq_univ_of_forall
  intro θ
  refine mem_iUnion.2 ⟨⟨D + 1, Nat.ne_of_gt (Nat.lt_add_one D)⟩, ?_⟩
  simp [constant_collisionSet_eq_univ]

lemma constant_not_fixedPairAlmostSure (D₁ D₂ : Obstacle) :
    ¬ fixedPairAlmostSure constantFarFieldModel D₁ D₂ := by
  intro h
  have htop : (volume : Measure Direction) Set.univ = 0 := by
    rw [fixedPairAlmostSure, constant_collisionSet_eq_univ] at h
    simp [constantFarFieldModel] at h
  simp at htop

lemma constant_not_fixedTargetAlmostSure (D : Obstacle) :
    ¬ fixedTargetAlmostSure constantFarFieldModel D := by
  intro h
  have htop : (volume : Measure Direction) Set.univ = 0 := by
    rw [fixedTargetAlmostSure, constant_fixedTargetFailureSet_eq_univ] at h
    simp [constantFarFieldModel] at h
  simp at htop

lemma constant_not_allClassInjective (θ : Direction) :
    ¬ allClassInjective constantFarFieldModel θ := by
  intro hinj
  have : (0 : Obstacle) = 1 := by
    apply hinj
    simp [constantFarFieldModel]
  exact Nat.zero_ne_one this

end FPW
