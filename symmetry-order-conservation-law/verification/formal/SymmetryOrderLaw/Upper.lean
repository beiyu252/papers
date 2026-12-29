import SymmetryOrderLaw.Wired

/-!
Identify the *whole* upper spectral block of a Hermitian matrix x I + y P.
Idempotence is sufficient, even when either eigenvalue has large multiplicity.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {A P : Mat d}

theorem resolution (a : A.IsHermitian) : ∑ z ∈ levels a, block a z = 1 := by
  simpa only [levels, pow_zero, one_smul] using (block_expansion a 0).symm

theorem act_block (a : A.IsHermitian) {z : ℝ} (hz : z ∈ levels a) :
    A * block a z = z • block a z := by
  have e := block_expansion a 1
  simp only [pow_one] at e
  conv_lhs => lhs; rw [e]
  unfold levels at hz
  rw [Finset.sum_mul, Finset.sum_eq_single_of_mem z hz]
  · rw [smul_mul_assoc, block_sq]
    ext i j
    simp [Complex.real_smul]
  intro w _ hw
  rw [smul_mul_assoc, block_orthogonal a hw, smul_zero]

theorem projection_on_levels (a : A.IsHermitian) (pp : P*P = P)
    {x y : ℝ} (hy : 0 < y) (hA : A = x • (1 : Mat d) + y • P)
    {z : ℝ} (hz : z ∈ levels a) :
    (z = x ∧ P * block a z = 0) ∨ (z = x+y ∧ P * block a z = block a z) := by
  let Q := block a z
  have q0 : Q ≠ 0 := by
    intro he
    have hp := size_positive a hz
    change 0 < Q.trace.re at hp
    simp [he] at hp
  have he : x • Q + y • (P*Q) = z • Q := by
    rw [← act_block a hz]
    change _ = A * Q
    conv_rhs => lhs; rw [hA]
    rw [Matrix.add_mul, smul_mul_assoc, smul_mul_assoc, one_mul]
  have hs := congrArg (fun X => P*X) he
  simp only [Matrix.mul_add, mul_smul_comm, ← mul_assoc, pp, ← add_smul] at hs
  by_cases hn : P*Q = 0
  · rw [hn, smul_zero, add_zero] at he
    exact Or.inl ⟨(smul_left_injective ℝ q0 he).symm,hn⟩
  · have ez : x+y = z := smul_left_injective ℝ hn hs
    rw [← ez, add_smul] at he
    exact Or.inr ⟨ez.symm,smul_right_injective _ hy.ne' (add_left_cancel he)⟩

theorem upper_block (a : A.IsHermitian) (pp : P*P = P) (p0 : P ≠ 0)
    {x y : ℝ} (hy : 0 < y) (hA : A = x • (1 : Mat d) + y • P) :
    x+y ∈ levels a ∧ block a (x+y) = P ∧ ∀ z ∈ levels a, z ≤ x+y := by
  have act := fun z hz => projection_on_levels a pp hy hA (z := z) hz
  have tot : ∑ z ∈ levels a, P * block a z = P := by
    rw [← Finset.mul_sum, resolution, mul_one]
  have hz0 (z) (hz : z ∈ levels a) (hn : z ≠ x+y) : P * block a z = 0 :=
    ((act z hz).resolve_right (fun h => hn h.1)).2
  have mem : x+y ∈ levels a := by
    by_contra h
    exact p0 (tot.symm.trans (Finset.sum_eq_zero fun z hz =>
      hz0 z hz (fun e => h (e ▸ hz))))
  rw [Finset.sum_eq_single_of_mem _ mem hz0] at tot
  have fix := ((act _ mem).resolve_left (fun h => (by linarith : x+y ≠ x) h.1)).2
  refine ⟨mem,fix.symm.trans tot,?_⟩
  intro z hz
  rcases act z hz with ⟨e,_⟩ | ⟨e,_⟩ <;> linarith

end

end SymmetryOrderLaw.Device
