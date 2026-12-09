-- trureturing-ref: 63185f022feaf2e0fd83ec4ad53ca657f4ea77f2
import Target
import D5.S3.Quantum.Matrix.CirculantUnitaryLiftRefutation

open D5.S3.Quantum.Matrix.CirculantUnitaryLiftRefutation

/-- Taking entrywise squared moduli preserves circulantness. -/
private theorem liftSubset (d : ℕ) :
    conjecture19DoublyCirculant d ⊆ conjecture19Circulant d ∩ conjecture19Unistochastic d := by
  rintro B ⟨z, hz, hB⟩
  refine ⟨⟨fun k => ‖z k‖ ^ 2, ?_⟩, ⟨Matrix.circulant z, hz, hB⟩⟩
  rw [hB]
  apply Matrix.ext
  intro i j
  simp [conjecture19SquaredModuli, Matrix.circulant_apply]

/-- The source equality is equivalent to the pinned lifting claim. -/
private theorem equalityIffClaim : wishpool_target_prop ↔ claim := by
  constructor
  · intro h d B hC hU
    by_cases hd : 0 < d
    · have hB : B ∈ conjecture19Circulant d ∩ conjecture19Unistochastic d := ⟨hC, hU⟩
      rw [h d hd] at hB
      exact hB
    · have hzero : d = 0 := Nat.eq_zero_of_not_pos hd
      subst d
      let z : Fin 0 → ℂ := fun _ => 0
      refine ⟨z, ?_, ?_⟩
      · have hz : Matrix.circulant z = 1 := by
          apply Matrix.ext
          intro i _
          exact Fin.elim0 i
        rw [hz]
        exact one_mem _
      · apply Matrix.ext
        intro i _
        exact Fin.elim0 i
  · intro h d _
    refine Set.Subset.antisymm ?_ (liftSubset d)
    intro B hB
    exact h d B hB.1 hB.2

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact D5.S3.Quantum.Matrix.CirculantUnitaryLiftRefutation.result (equalityIffClaim.mp h)
