import FPW.Core

namespace FPW
open Set MeasureTheory

abbrev Candidate := ℕ

noncomputable def fixedTargetFailureSet (M : ExperimentModel) (D : Obstacle) : Set Direction :=
  ⋃ (i : {D' : Obstacle // D' ≠ D}), collisionSet M D i.1

def pairwiseAlmostSure (M : ExperimentModel) : Prop :=
  ∀ ⦃D₁ D₂ : Obstacle⦄, D₁ ≠ D₂ → fixedPairAlmostSure M D₁ D₂

def fixedTargetAlmostSure (M : ExperimentModel) (D : Obstacle) : Prop :=
  M.directionMeasure (fixedTargetFailureSet M D) = 0

def libraryFailureSet (M : ExperimentModel) (library : Set Obstacle) (D : Obstacle) : Set Direction :=
  ⋃ (i : {D' : Obstacle // D' ∈ library ∧ D' ≠ D}), collisionSet M D i.1

def fixedTargetUniqueOn (M : ExperimentModel) (library : Set Obstacle)
    (D : Obstacle) (θ : Direction) : Prop :=
  ∀ D', D' ∈ library → M.farField D' θ = M.farField D θ → D' = D

lemma pairwiseAlmostSure_implies_fixedTargetAlmostSure
    (M : ExperimentModel) (hpair : pairwiseAlmostSure M) (D : Obstacle) :
    fixedTargetAlmostSure M D := by
  unfold fixedTargetAlmostSure fixedTargetFailureSet
  refine le_antisymm ?_ bot_le
  calc
    M.directionMeasure (⋃ i : {D' : Obstacle // D' ≠ D}, collisionSet M D i.1)
        ≤ ∑' D' : {D' : Obstacle // D' ≠ D},
            M.directionMeasure (collisionSet M D D'.1) := measure_iUnion_le _
    _ = 0 := by
      have hz : ∀ i : {D' : Obstacle // D' ≠ D},
          M.directionMeasure (collisionSet M D i.1) = 0 :=
        fun i => hpair (Ne.symm i.property)
      simp [hz]

lemma fixedTargetAlmostSure_of_countable_library
    (M : ExperimentModel) (library : Set Obstacle)
    (_hcount : library.Countable)
    (hpair : ∀ ⦃D₁ D₂⦄, D₁ ∈ library → D₂ ∈ library → D₁ ≠ D₂ →
      fixedPairAlmostSure M D₁ D₂) (D : Obstacle) (hD : D ∈ library) :
    M.directionMeasure (libraryFailureSet M library D) = 0 := by
  unfold libraryFailureSet
  unfold fixedPairAlmostSure at hpair
  refine le_antisymm ?_ bot_le
  calc
    M.directionMeasure
        (⋃ i : {D' : Obstacle // D' ∈ library ∧ D' ≠ D},
          collisionSet M D i.1)
        ≤ ∑' i : {D' : Obstacle // D' ∈ library ∧ D' ≠ D},
            M.directionMeasure (collisionSet M D i.1) := measure_iUnion_le _
    _ = 0 := by
      have hz : ∀ i : {D' : Obstacle // D' ∈ library ∧ D' ≠ D},
          M.directionMeasure (collisionSet M D i.1) = 0 :=
        fun i => hpair hD i.property.1 (Ne.symm i.property.2)
      simp [hz]

lemma fixedTargetUniqueOn_of_not_libraryFailure
    (M : ExperimentModel) (library : Set Obstacle) (D : Obstacle) (θ : Direction)
    (hθ : θ ∉ libraryFailureSet M library D) :
    fixedTargetUniqueOn M library D θ := by
  intro D' hD' hdata
  by_contra hne
  apply hθ
  unfold libraryFailureSet
  refine mem_iUnion.2 ⟨⟨D', hD', hne⟩, ?_⟩
  simpa [collisionSet] using hdata.symm

lemma fixedTargetUniqueOn_ae_of_countable_library
    (M : ExperimentModel) (library : Set Obstacle)
    (_hcount : library.Countable)
    (hpair : ∀ ⦃D₁ D₂⦄, D₁ ∈ library → D₂ ∈ library → D₁ ≠ D₂ →
      fixedPairAlmostSure M D₁ D₂) (D : Obstacle) (hD : D ∈ library) :
    ∀ᵐ θ ∂M.directionMeasure, fixedTargetUniqueOn M library D θ := by
  apply ae_iff.mpr
  apply measure_mono_null
    (s := {θ | ¬ fixedTargetUniqueOn M library D θ})
    (t := libraryFailureSet M library D)
  · intro θ hθ
    by_contra hnot
    exact hθ (fixedTargetUniqueOn_of_not_libraryFailure M library D θ hnot)
  · exact fixedTargetAlmostSure_of_countable_library M library _hcount hpair D hD

lemma fixedTargetUnique_of_not_failure
    (M : ExperimentModel) (D : Obstacle) (θ : Direction)
    (hθ : θ ∉ fixedTargetFailureSet M D) : fixedTargetUnique M D θ := by
  intro D' hdata
  by_contra hne
  apply hθ
  refine mem_iUnion.2 ⟨⟨D', hne⟩, ?_⟩
  simpa [collisionSet] using hdata.symm

def nearCollisionSet (M : ExperimentModel) (D₁ D₂ : Obstacle) (ε : ℝ) : Set Direction :=
  {θ | dist (M.farField D₁ θ) (M.farField D₂ θ) ≤ ε}

lemma nearCollision_mono (M : ExperimentModel) (D₁ D₂ : Obstacle)
    {ε δ : ℝ} (hεδ : ε ≤ δ) : nearCollisionSet M D₁ D₂ ε ⊆ nearCollisionSet M D₁ D₂ δ := by
  intro θ hθ
  exact le_trans hθ hεδ

def nearCollisionProbability (M : ExperimentModel) (D₁ D₂ : Obstacle) (ε : ℝ) : ENNReal :=
  M.directionMeasure (nearCollisionSet M D₁ D₂ ε)

lemma nearCollisionProbability_mono (M : ExperimentModel) (D₁ D₂ : Obstacle)
    {ε δ : ℝ} (hεδ : ε ≤ δ) :
    nearCollisionProbability M D₁ D₂ ε ≤ nearCollisionProbability M D₁ D₂ δ := by
  exact measure_mono (nearCollision_mono M D₁ D₂ hεδ)

lemma noise_overlap_implies_nearCollision
    (M : ExperimentModel) (D₁ D₂ : Obstacle) (θ : Direction)
    {δ : ℝ} {y : FarField}
    (h₁ : dist y (M.farField D₁ θ) ≤ δ)
    (h₂ : dist y (M.farField D₂ θ) ≤ δ) :
    θ ∈ nearCollisionSet M D₁ D₂ (2 * δ) := by
  unfold nearCollisionSet
  calc
    dist (M.farField D₁ θ) (M.farField D₂ θ)
        ≤ dist (M.farField D₁ θ) y + dist y (M.farField D₂ θ) := dist_triangle _ _ _
    _ = dist y (M.farField D₁ θ) + dist y (M.farField D₂ θ) := by rw [dist_comm (M.farField D₁ θ) y]
    _ ≤ δ + δ := add_le_add h₁ h₂
    _ = 2 * δ := by ring

def noiseAmbiguitySet (M : ExperimentModel) (D₁ D₂ : Obstacle) (δ : ℝ) : Set Direction :=
  {θ | ∃ y : FarField,
    dist y (M.farField D₁ θ) ≤ δ ∧ dist y (M.farField D₂ θ) ≤ δ}

lemma noiseAmbiguitySet_subset_nearCollision
    (M : ExperimentModel) (D₁ D₂ : Obstacle) (δ : ℝ) :
    noiseAmbiguitySet M D₁ D₂ δ ⊆ nearCollisionSet M D₁ D₂ (2 * δ) := by
  intro θ hθ
  rcases hθ with ⟨y, h₁, h₂⟩
  exact noise_overlap_implies_nearCollision M D₁ D₂ θ h₁ h₂

def noiseAmbiguityProbability (M : ExperimentModel) (D₁ D₂ : Obstacle) (δ : ℝ) : ENNReal :=
  M.directionMeasure (noiseAmbiguitySet M D₁ D₂ δ)

lemma noiseAmbiguityProbability_le_nearCollisionProbability
    (M : ExperimentModel) (D₁ D₂ : Obstacle) (δ : ℝ) :
    noiseAmbiguityProbability M D₁ D₂ δ ≤
      nearCollisionProbability M D₁ D₂ (2 * δ) := by
  exact measure_mono (noiseAmbiguitySet_subset_nearCollision M D₁ D₂ δ)

end FPW
