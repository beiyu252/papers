import Unified.Bridge
import Unified.Measurement

/-! Coordinate-free score and finite symmetry restrictions. -/
noncomputable section
namespace Unified
open Matrix Finset SymmetryOrderLaw
open SymmetryOrder
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι]

def value (A : Mat ι) (t : ℝ) (Y : Mat ι) : ℝ :=
  2 * Real.sqrt (t*(1-t)) * (reading A Y - weight ι * Y.trace.re) -
  (t * reading A (Y*Y) + (1-t) * weight ι * (Y*Y).trace.re)

theorem diagonal_read (p : ι → ℝ) (Y : Mat ι) :
    reading (Kraus.diag p) Y = ∑ i, p i * (Y i i).re :=
  SymmetryOrder.Prediction.MatrixStates.expect_diag p Y

theorem diagonal_value (p : ι → ℝ) (Y : Mat ι) (t : ℝ) :
    value (Kraus.diag p) t Y = experiment p t Y := by
  unfold value experiment
  rw [diagonal_read, diagonal_read]
  simp only [Matrix.trace, diag_apply, Complex.re_sum, Finset.mul_sum,
    ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine sum_congr rfl (fun i _ => ?_)
  unfold response
  ring

def rot (V X : Mat ι) := V * X * Vᴴ

theorem rot_prod {V : Mat ι} (hv : Vᴴ * V = 1) (X Y : Mat ι) :
    rot V X * rot V Y = rot V (X*Y) := by
  unfold rot
  rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, Matrix.mul_assoc (V*X) Vᴴ V, hv,
    Matrix.mul_one, Matrix.mul_assoc V X Y]

theorem rot_back {V : Mat ι} (hv : Vᴴ * V = 1) (X : Mat ι) :
    rot Vᴴ (rot V X) = X := by
  unfold rot
  rw [conjTranspose_conjTranspose, ← Matrix.mul_assoc, ← Matrix.mul_assoc,
    hv, Matrix.one_mul, Matrix.mul_assoc, hv, Matrix.mul_one]

omit [DecidableEq ι] in
theorem rot_hermitian (V : Mat ι) {Y : Mat ι} (hy : Y.IsHermitian) :
    (rot V Y).IsHermitian := by
  rw [Matrix.IsHermitian, rot, conjTranspose_mul, conjTranspose_mul,
    conjTranspose_conjTranspose, hy.eq, Matrix.mul_assoc]

theorem value_rot {V : Mat ι} (hv : Vᴴ * V = 1) (X Y : Mat ι) (t : ℝ) :
    value (rot V X) t (rot V Y) = value X t Y := by
  have tr (Z : Mat ι) : (rot V Z).trace = Z.trace := Kraus.trace_rotate V hv Z
  simp only [value, reading, rot_prod hv, tr]

/-- Functional calculus preserves commutation, including repeated eigenvalues. -/
theorem diag_comm {p : ι → ℝ} (f : ℝ → ℝ) {U : Mat ι}
    (h : Commute (Kraus.diag p) U) : Commute (Kraus.diag (f ∘ p)) U := by
  rw [commute_iff_eq]
  ext i j
  have e := congrArg (fun Z : Mat ι => Z i j) h.eq
  simp only [Kraus.diag, diagonal_mul, mul_diagonal, Function.comp_apply] at e ⊢
  by_cases z : U i j = 0
  · simp [z]
  rw [mul_comm (U i j)] at e ⊢
  rw [Complex.ofReal_injective (mul_right_cancel₀ z e)]

theorem spectral_comm {V : Mat ι} (hv : Vᴴ * V = 1) (hw : V * Vᴴ = 1)
    {p : ι → ℝ} (f : ℝ → ℝ) {U : Mat ι}
    (h : Commute (rot V (Kraus.diag p)) U) :
    Commute (rot V (Kraus.diag (f ∘ p))) U := by
  have hw' : (Vᴴ)ᴴ * Vᴴ = 1 := by rw [conjTranspose_conjTranspose, hw]
  have e := congrArg (rot Vᴴ) h.eq
  rw [← rot_prod hw', ← rot_prod hw', rot_back hv] at e
  have e' := congrArg (rot V) (diag_comm f (U := rot Vᴴ U) (p := p) e).eq
  have r : rot V (rot Vᴴ U) = U := by simpa only [conjTranspose_conjTranspose] using rot_back hw' U
  rw [← rot_prod hv, ← rot_prod hv, r] at e'
  exact e'

variable [Nonempty ι] {A B : Mat ι}

theorem value_bound (h : State A) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1)
    {Y : Mat ι} (hy : Y.IsHermitian) :
    value A t Y ≤ gain h.1.isHermitian.eigenvalues t := by
  obtain ⟨hp,V,hv,hw,he⟩ := spectral_witness h
  have e := experiment_le hp.1 ht (rot_hermitian Vᴴ hy)
  rw [← diagonal_value, ← value_rot hv, show rot V (Kraus.diag _) = A from he.symm] at e
  have r : rot V (rot Vᴴ Y) = Y := by
    have hw' : (Vᴴ)ᴴ * Vᴴ = 1 := by rw [conjTranspose_conjTranspose, hw]
    simpa only [conjTranspose_conjTranspose] using rot_back hw' Y
  rw [r] at e
  exact e

theorem value_witness (h : State A) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    ∃ Y : Mat ι, Y.IsHermitian ∧
      (∀ U : Mat ι, Commute A U → Commute Y U) ∧
      value A t Y = gain h.1.isHermitian.eigenvalues t := by
  let p := h.1.isHermitian.eigenvalues
  let b := optimal (weight ι) t ∘ p
  obtain ⟨hp,V,hv,hw,he⟩ := spectral_witness h
  refine ⟨rot V (Kraus.diag b), rot_hermitian V (Kraus.diag_adj b), ?_, ?_⟩
  · intro U hU
    rw [he] at hU
    exact spectral_comm hv hw (optimal (weight ι) t) hU
  · have er : A = rot V (Kraus.diag p) := he
    conv_lhs => rw [er, value_rot hv, diagonal_value]
    refine sum_congr rfl (fun i _ => ?_)
    have e := complete_square (weight_pos ι) ht (hp.1 i) (b i)
    have eq : b i = optimal (weight ι) t (h.1.isHermitian.eigenvalues i) := rfl
    rw [← eq, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero] at e
    simpa [Kraus.diag, Matrix.diagonal_mul_diagonal, pow_two, p] using (sub_eq_zero.mp e).symm

variable {g : Type} [Fintype g]

/-- Finite twirl, allowing repetitions and zero weights in the group list. -/
structure Average (A B : Mat ι) (U : g → Mat ι) (w : g → ℝ) : Prop where
  unitary : ∀ i, star (U i) * U i = 1
  nonneg : ∀ i, 0 ≤ w i
  normalized : ∑ i, w i = 1
  invariant : ∀ i, Commute B (U i)
  formula : ∑ i, (w i : ℂ) • (U i * A * star (U i)) = B

omit [Nonempty ι] in
theorem Average.matching {U : g → Mat ι} {w : g → ℝ} (h : Average A B U w) :
    MomentMatch A B := finite_twirl U w h.unitary h.normalized h.invariant h.formula

omit [Nonempty ι] in
theorem Average.read {U : g → Mat ι} {w : g → ℝ} (h : Average A B U w)
    {Y : Mat ι} (hy : ∀ i, Commute Y (U i)) : reading A Y = reading B Y := by
  have oneTerm (i : g) :
      (Y * (U i * A * star (U i))).trace = (Y*A).trace := by
    rw [← mul_assoc, ← mul_assoc, (hy i).eq, trace_mul_cycle, ← mul_assoc,
      h.unitary i, one_mul]
  have e : (Y*B).trace = (Y*A).trace := by
    rw [← h.formula, Finset.mul_sum, trace_sum]
    simp only [mul_smul_comm, trace_smul, smul_eq_mul, oneTerm]
    rw [← Finset.sum_mul, ← Complex.ofReal_sum, h.normalized, Complex.ofReal_one, one_mul]
  rw [reading, reading, trace_mul_comm A Y, trace_mul_comm B Y, e]

omit [Nonempty ι] in
theorem Average.same_value {U : g → Mat ι} {w : g → ℝ} (h : Average A B U w)
    {Y : Mat ι} (hy : ∀ i, Commute Y (U i)) (t : ℝ) : value A t Y = value B t Y := by
  unfold value
  rw [h.read hy, h.read (fun i => (hy i).mul_left (hy i))]

/-- The restricted optimum is the gain of the averaged state, not merely
an upper bound. The same proof gives the nonnegative residual. -/
theorem restricted_optimum {U : g → Mat ι} {w : g → ℝ} (h : Average A B U w)
    (ha : State A) (hb : State B) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    IsGreatest {z : ℝ | ∃ Y : Mat ι, Y.IsHermitian ∧
      (∀ i, Commute Y (U i)) ∧ value A t Y = z}
      (gain hb.1.isHermitian.eigenvalues t) ∧
    0 ≤ gain ha.1.isHermitian.eigenvalues t - gain hb.1.isHermitian.eigenvalues t := by
  obtain ⟨Y,hy,hc,he⟩ := value_witness hb ht
  have hu (i : g) := hc (U i) (h.invariant i)
  have ev := (h.same_value hu t).trans he
  refine ⟨⟨⟨Y,hy,hu,ev⟩,?_⟩, sub_nonneg.mpr (ev ▸ value_bound ha ht hy)⟩
  rintro _ ⟨Z,hz,hc',rfl⟩
  rw [h.same_value hc']
  exact value_bound hb ht hz

end Unified
