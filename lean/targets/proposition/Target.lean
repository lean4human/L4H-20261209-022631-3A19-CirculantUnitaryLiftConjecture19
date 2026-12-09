import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Circulant
import Mathlib.LinearAlgebra.UnitaryGroup

/-- Entrywise squared moduli of a complex matrix. -/
noncomputable def conjecture19SquaredModuli {d : ℕ}
    (U : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℝ :=
  Matrix.of fun i j => ‖U i j‖ ^ 2

def conjecture19Circulant (d : ℕ) : Set (Matrix (Fin d) (Fin d) ℝ) :=
  {B | ∃ v : Fin d → ℝ, B = Matrix.circulant v}

def conjecture19Unistochastic (d : ℕ) : Set (Matrix (Fin d) (Fin d) ℝ) :=
  {B | ∃ U ∈ Matrix.unitaryGroup (Fin d) ℂ, B = conjecture19SquaredModuli U}

def conjecture19DoublyCirculant (d : ℕ) : Set (Matrix (Fin d) (Fin d) ℝ) :=
  {B | ∃ z : Fin d → ℂ, Matrix.circulant z ∈ Matrix.unitaryGroup (Fin d) ℂ ∧
    B = conjecture19SquaredModuli (Matrix.circulant z)}

/-- Conjecture 19 of Rajchel-Mieldzioć, Korzekwa, Puchała and Życzkowski. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    conjecture19Circulant d ∩ conjecture19Unistochastic d = conjecture19DoublyCirculant d
