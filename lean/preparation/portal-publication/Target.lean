import Mathlib

-- Generalized binomial coefficient, as defined in the source:
-- \binom{w}{j} = \prod_{r=0}^{j-1}(w-r) / j!
noncomputable def gbinom (w : ℂ) (j : ℕ) : ℂ :=
  (∏ r ∈ Finset.range j, (w - (r : ℂ))) / (Nat.factorial j : ℂ)

-- D_n(z) = det_{1 ≤ i,j ≤ n} \binom{i^2+z}{j} (one-based indices; Fin n index i stands for i+1)
noncomputable def shiftedDet (n : ℕ) (z : ℂ) : ℂ :=
  Matrix.det (fun i j : Fin n => gbinom ((((i : ℕ) + 1 : ℕ) : ℂ) ^ 2 + z) ((j : ℕ) + 1))

-- Bala's conjecture in A086205 (rev. 35): a(n) = D_n(z) for arbitrary complex z,
-- where a(n) = D_n(0). The paper refutes it (n = 1, z = 1: D_1(1) = 2 ≠ 1 = a_1).
def wishpool_target_prop : Prop :=
  ¬ (∀ (n : ℕ) (z : ℂ), shiftedDet n z = shiftedDet n 0)
