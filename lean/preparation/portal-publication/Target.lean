import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- The binary digits of u are weighted by powers of t, starting at the least significant digit. -/
noncomputable def SobolewskiUlasHankelZeroInfinitude.digitSum (u : ℕ) (t : ℂ) : ℂ :=
  ((Nat.digits 2 u).mapIdx fun j d => (d : ℂ) * t ^ j).sum

/-- The determinant of the Hankel matrix with entries given by the weighted digit sums. -/
noncomputable def SobolewskiUlasHankelZeroInfinitude.hankel (n : ℕ) (t : ℂ) : ℂ :=
  (Matrix.of fun i j : Fin n =>
    SobolewskiUlasHankelZeroInfinitude.digitSum ((i : ℕ) + (j : ℕ)) t).det

/-- Section 5, question (2). A zero at a size at least two implies zeros at arbitrarily large sizes. -/
def wishpool_target_prop : Prop :=
  ∀ t₀ : ℂ,
    (∃ n : ℕ, 2 ≤ n ∧ SobolewskiUlasHankelZeroInfinitude.hankel n t₀ = 0) →
    ∀ B : ℕ, ∃ n : ℕ,
      2 ≤ n ∧ B ≤ n ∧ SobolewskiUlasHankelZeroInfinitude.hankel n t₀ = 0
