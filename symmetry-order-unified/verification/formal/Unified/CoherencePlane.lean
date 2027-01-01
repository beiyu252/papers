import Unified.EntropyChart

/-!
A two-dimensional real plane from one complex off-diagonal entry. Conjugation by a diagonal unitary gives equal readings at equal radii.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
variable {a b : I}

def slot (a b : I) (z : ℂ) : Mat I := Matrix.of fun i j =>
  if i = a ∧ j = b then z else if i = b ∧ j = a then star z else 0

omit [Nonempty I] in
theorem slot_trace (ne : a ≠ b) (z : ℂ) : (slot a b z).trace = 0 := by
  apply Finset.sum_eq_zero
  intro i _
  have m : ¬(i = a ∧ i = b) := fun h => ne (h.1.symm.trans h.2)
  have n : ¬(i = b ∧ i = a) := fun h => m h.symm
  change slot a b z i i = 0
  simp [slot,m,n]

omit [Nonempty I] [Fintype I] in
theorem slot_adjoint (ne : a ≠ b) (z : ℂ) : (slot a b z).IsHermitian := by
  ext i j
  rw [conjTranspose_apply]
  simp only [slot,Matrix.of_apply]
  by_cases h : i = a ∧ j = b
  · obtain ⟨rfl,rfl⟩ := h
    simp [ne,ne.symm]
  by_cases k : i = b ∧ j = a
  · obtain ⟨rfl,rfl⟩ := k
    simp [ne,ne.symm]
  have h' : ¬(j = b ∧ i = a) := fun p => h p.symm
  have k' : ¬(j = a ∧ i = b) := fun p => k p.symm
  simp [h,k,h',k']

def loc (a b : I) (z : ℂ) := encode (mixed I + slot a b z)

theorem embed_loc (ne : a ≠ b) (z : ℂ) : outputMap I (loc a b z) = slot a b z := by
  have h : State (mixed I) := white_state I
  rw [loc,recover,centered (h.1.1.add (slot_adjoint ne z)),add_sub_cancel_left]
  rw [trace_add,slot_trace ne,add_zero,h.2]

theorem place_loc (ne : a ≠ b) (z : ℂ) :
    point (loc a b z) = mixed I + slot a b z := by rw [point,embed_loc ne]

theorem loc_coords (ne : a ≠ b) (x y : ℝ) :
    x • loc a b 1 + y • loc a b Complex.I = loc a b (x + y * Complex.I) := by
  apply output_inj
  rw [map_add,map_smul,map_smul,embed_loc ne,embed_loc ne,embed_loc ne]
  ext i j
  simp only [Matrix.add_apply,Matrix.smul_apply,slot,Matrix.of_apply]
  split_ifs <;> simp [Complex.real_smul]

theorem pair_free (ne : a ≠ b) {x y : ℝ}
    (e : x • loc a b 1 + y • loc a b Complex.I = 0) : x = 0 ∧ y = 0 := by
  rw [loc_coords ne] at e
  have t := congrArg (outputMap I) e
  rw [map_zero,embed_loc ne] at t
  have r := congrArg (fun A => A a b) t
  simp [slot] at r
  exact ⟨by simpa using congrArg Complex.re r,by simpa using congrArg Complex.im r⟩

end

section
variable {a b : I} {X Y : Mat I} {x y r : ℝ}

omit [Nonempty I] in
theorem equal_readings {c d : ℝ} (hx : Reading X c) (hy : Reading Y d)
    {u : unitaryGroup I ℂ} (h : rotate u X = Y) : c = d := by
  obtain ⟨v,rfl⟩ := hx
  obtain ⟨w,rfl⟩ := hy
  have eq (n : ℕ) : ∑ i, v.1.1.eigenvalues i ^ n = ∑ i, w.1.1.eigenvalues i ^ n := by
    rw [← trace_moment v.1.1,← trace_moment w.1.1,← h,rotate_trace]
  exact congrArg (Real.log (Fintype.card I) / Real.log 2 - ·)
    (all_statistics eq (fun t => -(t * Real.log t) / Real.log 2))

theorem turn (ne : a ≠ b) (z w : ℂ) (hw : star w * w = 1) :
    ∃ u : unitaryGroup I ℂ, rotate u (point (loc a b z)) = point (loc a b (z*w)) := by
  let v (j : I) : ℂ := if j = b then w else 1
  have hv (j : I) : star (v j) * v j = 1 := by
    unfold v
    split
    · exact hw
    · simp
  have mem : diagonal v ∈ unitaryGroup I ℂ := by
    apply mem_unitaryGroup_iff.mpr
    change diagonal v * (diagonal v)ᴴ = 1
    rw [diagonal_conjTranspose,diagonal_mul_diagonal,← diagonal_one]
    exact congrArg diagonal (funext fun i => (mul_comm _ _).trans (hv i))
  let u : unitaryGroup I ℂ := ⟨diagonal v,mem⟩
  refine ⟨u,?_⟩
  have fixed : rotate u (mixed I) = mixed I := by
    rw [mixed,← Complex.ofReal_natCast,← Complex.ofReal_inv,Complex.coe_smul,
      map_smul,rotate_one]
  rw [place_loc ne,place_loc ne,map_add,fixed]
  congr 1
  change (diagonal v)ᴴ * slot a b z * diagonal v = _
  ext i j
  rw [diagonal_conjTranspose,mul_diagonal,diagonal_mul,Pi.star_apply]
  simp only [slot,Matrix.of_apply]
  split_ifs with h g
  · obtain ⟨rfl,rfl⟩ := h
    simp [v,ne]
  · obtain ⟨rfl,rfl⟩ := g
    simp [v,ne,mul_comm]
  · simp

theorem phase (ne : a ≠ b) (hr : r ≠ 0) (sq : x^2 + y^2 = r^2) :
    ∃ u : unitaryGroup I ℂ, rotate u (point (r • loc a b 1)) =
      point (x • loc a b 1 + y • loc a b Complex.I) := by
  let z : ℂ := x + y * Complex.I
  have e : z * star z = (r : ℂ) ^ 2 := by
    rw [show z * star z = ↑(Complex.normSq z) from Complex.mul_conj _,Complex.normSq_apply]
    simp [z,← pow_two]
    exact_mod_cast sq
  have w : star (z/r) * (z/r) = 1 := by
    rw [star_div₀,show star (r : ℂ) = r by simp,div_mul_div_comm,
      mul_comm (star z),e,pow_two,div_self (by exact_mod_cast mul_ne_zero hr hr)]
  obtain ⟨u,hu⟩ := turn ne r _ w
  rw [mul_div_cancel₀ _ (by exact_mod_cast hr : (r : ℂ) ≠ 0)] at hu
  rw [loc_coords ne]
  simpa using (show ∃ u : unitaryGroup I ℂ, rotate u (point (r • loc a b 1 +
      (0:ℝ) • loc a b Complex.I)) = point (loc a b z) from
    ⟨u,by rw [loc_coords ne]; simpa using hu⟩)

end

end Unified.SharpSamples
