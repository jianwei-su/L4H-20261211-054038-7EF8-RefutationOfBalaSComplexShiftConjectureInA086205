import Mathlib
import Target

/-! Refutation: at size one and shift one, the determinant is binom(2,1) = 2, while at shift zero it is binom(1,1) = 1. -/

theorem wishpool_solution : wishpool_target_prop := by
  intro h
  have h1 := h 1 1
  simp only [shiftedDet, gbinom] at h1
  rw [Matrix.det_fin_one, Matrix.det_fin_one] at h1
  norm_num at h1
