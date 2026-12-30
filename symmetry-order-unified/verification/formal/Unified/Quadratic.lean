import Unified.Operational

/-! Operational normalization and the exact equality case of the
quadratic variational principle (equations 1–5). -/
noncomputable section
namespace Unified
open Matrix Finset SymmetryOrderLaw
open scoped ComplexOrder

theorem label_formulas {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    labelPos t = Real.sqrt ((1-t)/t) ∧
    labelNeg t = -Real.sqrt (t/(1-t)) := by
  have ht' := ht.1
  have hu := sub_pos.mpr ht.2
  unfold labelPos labelNeg
  rw [Real.sqrt_mul ht'.le, Real.sqrt_div hu.le, Real.sqrt_div ht'.le, neg_div]
  have h₁ := Real.sqrt_pos.2 ht'
  have h₂ := Real.sqrt_pos.2 hu
  constructor
  · field_simp
    rw [Real.sq_sqrt ht'.le]
  · congr 1
    field_simp
    rw [Real.sq_sqrt hu.le]

theorem constant_risk {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) (c : ℝ) :
    t * (labelPos t - c)^2 + (1-t) * (labelNeg t - c)^2 = 1 + c^2 := by
  obtain ⟨_,_,h₁,h₂⟩ := standardized ht
  linear_combination h₂ - 2*c*h₁

variable {ι : Type} [Fintype ι] [DecidableEq ι] {A B Y : Mat ι}

omit [DecidableEq ι] in
theorem state_trace (ha : State A) : A.trace = 1 := by
  exact Complex.ext ha.2 (Complex.nonneg_iff.mp ha.1.trace_nonneg).2.symm

omit [DecidableEq ι] in
theorem hermitian_pair_real (ha : A.IsHermitian) (hb : B.IsHermitian) :
    (A * B).trace.im = 0 := by
  have h : star (A*B).trace = (A*B).trace := by
    rw [← trace_conjTranspose, conjTranspose_mul, ha.eq, hb.eq, trace_mul_comm]
  have e := congrArg Complex.im h
  simp only [Complex.star_def, Complex.conj_im] at e
  linarith

/-- A projective measurement groups all equal eigenvalues into one event. -/
theorem risk_by_levels (ha : State A) (hy : Y.IsHermitian) (z : ℝ) :
    squareLoss A Y z =
      ∑ y ∈ levels hy, (z-y)^2 * reading (block hy y) A := by
  have h₁ := against_power A hy 1
  have h₂ := against_power A hy 2
  simp only [against, pow_one, pow_two] at h₁ h₂
  rw [loss_expand ha, show reading A Y = reading Y A from by
      rw [reading, reading, trace_mul_comm],
    show reading A (Y*Y) = reading (Y*Y) A from by
      rw [reading, reading, trace_mul_comm]]
  calc
    _ = z^2 * (∑ y ∈ levels hy, reading (block hy y) A) -
        2*z*(∑ y ∈ levels hy, y * reading (block hy y) A) +
        ∑ y ∈ levels hy, y*y * reading (block hy y) A := by
          rw [level_sum hy ha, levels, h₁, h₂, mul_one]
    _ = _ := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      exact sum_congr rfl fun _ _ => by ring

theorem square_diagonal (hy : Y.IsHermitian) (i : ι) :
    ((Y*Y) i i).re = (Y i i).re^2 + ∑ j ∈ univ.erase i, ‖Y i j‖^2 := by
  have h (j : ι) : (Y i j * Y j i).re = ‖Y i j‖^2 := by
    conv_lhs => rw [← hy.apply j i]
    rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq]
  have hi : (Y i i).im = 0 := Complex.conj_eq_iff_im.mp (hy.apply i i)
  rw [Matrix.mul_apply, Complex.re_sum]
  simp_rw [h]
  rw [← sum_erase_add _ _ (mem_univ i), add_comm, Complex.sq_norm, Complex.normSq_apply, hi]
  ring

variable [Nonempty ι] {p : ι → ℝ} {t : ℝ}

/-- Exact matrix remainder. The second sum retains all off-diagonal terms. -/
theorem experiment_gap (hp : ∀ i, 0 ≤ p i) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (hy : Y.IsHermitian) :
    gain p t - experiment p t Y =
      (∑ i, (t*p i + (1-t)*weight ι) * ((Y i i).re - optimal (weight ι) t (p i))^2) +
      ∑ i, (t*p i + (1-t)*weight ι) * ∑ j ∈ univ.erase i, ‖Y i j‖^2 := by
  unfold gain experiment
  rw [← sum_sub_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [square_diagonal hy]
  linear_combination complete_square (weight_pos ι) ht (hp i) (Y i i).re

theorem unique_experiment_optimum (hp : ∀ i, 0 ≤ p i) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (hy : Y.IsHermitian) :
    experiment p t Y = gain p t ↔
    Y = diagonal (fun i => (optimal (weight ι) t (p i) : ℂ)) := by
  have m (i : ι) := mix_pos (weight_pos ι) (hp i) ht
  have h₀ (i : ι) : 0 ≤ ∑ j ∈ univ.erase i, ‖Y i j‖^2 :=
    sum_nonneg fun _ _ => sq_nonneg _
  constructor
  · intro e
    have gap := experiment_gap hp ht hy
    rw [e, sub_self, eq_comm, add_eq_zero_iff_of_nonneg
      (sum_nonneg fun i _ => mul_nonneg (m i).le (sq_nonneg _))
      (sum_nonneg fun i _ => mul_nonneg (m i).le (h₀ i))] at gap
    have d := (sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg (m i).le (sq_nonneg _)).mp gap.1
    have o := (sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg (m i).le (h₀ i)).mp gap.2
    apply Matrix.ext
    intro i j
    by_cases h : i = j
    · subst j
      have eq := (mul_eq_zero.mp (d i (mem_univ i))).resolve_left (m i).ne'
      rw [diagonal_apply_eq]
      exact Complex.ext (sub_eq_zero.mp (sq_eq_zero_iff.mp eq))
        (Complex.conj_eq_iff_im.mp (hy.apply i i))
    · have eq := (mul_eq_zero.mp (o i (mem_univ i))).resolve_left (m i).ne'
      have eq' := (sum_eq_zero_iff_of_nonneg fun j _ => sq_nonneg ‖Y i j‖).mp eq j
        (mem_erase.mpr ⟨Ne.symm h,mem_univ _⟩)
      rw [diagonal_apply_ne _ h]
      exact norm_eq_zero.mp (sq_eq_zero_iff.mp eq')
  · intro e
    have gap := experiment_gap hp ht hy
    apply Eq.symm
    apply sub_eq_zero.mp
    rw [gap,e]
    simp only [diagonal_apply_eq, Complex.ofReal_re, sub_self, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow, mul_zero, sum_const_zero, zero_add]
    exact sum_eq_zero fun i _ => mul_eq_zero_of_right _ (sum_eq_zero fun j hj => by
      rw [diagonal_apply_ne _ (mem_erase.mp hj).1.symm, norm_zero]; norm_num)

/-- The uniqueness statement is independent of the chosen eigenbasis.
The unitary maps the diagonal state to the laboratory state. -/
theorem unique_value_optimum {V : Mat ι} (hv : Vᴴ * V = 1) (hw : V * Vᴴ = 1)
    (hp : ∀ i, 0 ≤ p i) (ht : t ∈ Set.Ioo (0:ℝ) 1) (hy : Y.IsHermitian) :
    value (rot V (SymmetryOrder.Kraus.diag p)) t Y = gain p t ↔
      Y = rot V (SymmetryOrder.Kraus.diag (optimal (weight ι) t ∘ p)) := by
  have back : rot V (rot Vᴴ Y) = Y := by
    have hw' : (Vᴴ)ᴴ * Vᴴ = 1 := by rw [conjTranspose_conjTranspose, hw]
    simpa only [conjTranspose_conjTranspose] using rot_back hw' Y
  have e := unique_experiment_optimum hp ht (rot_hermitian Vᴴ hy)
  rw [← diagonal_value, ← value_rot hv, back] at e
  rw [e]
  constructor
  · intro he
    rw [← back, he]
    rfl
  · intro he
    rw [he, rot_back hv]
    rfl

end Unified
