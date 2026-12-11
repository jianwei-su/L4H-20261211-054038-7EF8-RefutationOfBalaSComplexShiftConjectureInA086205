import Mathlib
import Target

/-! Refutation: at size one and shift one, the determinant is binom(2,1) = 2, while at shift zero it is binom(1,1) = 1. -/

theorem a086205_size_one (z : ℂ) :
    shiftedDet 1 z = gbinom (((((0 : Fin 1) : ℕ) + 1 : ℕ) : ℂ) ^ 2 + z) (((0 : Fin 1) : ℕ) + 1) :=
  Matrix.det_fin_one _

theorem wishpool_solution : wishpool_target_prop := by
  intro h
  have h1 := h 1 1
  rw [a086205_size_one, a086205_size_one] at h1
  norm_num [gbinom] at h1
