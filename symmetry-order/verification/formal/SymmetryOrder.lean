import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Convex.Birkhoff
import Mathlib.Algebra.Order.Rearrangement
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.SemiringInverse
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# Symmetry–order conservation: checked statements

This file is independent of the numerical experiments.  The channel is specified
by an arbitrary finite family of complex Kraus matrices, not by test fixtures.
For squared Hilbert–Schmidt intensity, the three inputs I, D, and J (all ones)
are the probes in Eq. (5), with I and J multiplied by d.  Homogeneity explains
why using these matrices is equivalent.  The general detector theorem uses
the scalar derivative bound and an independent proof of strict spectral
comparison.  The integral arguments remain analytic proofs in the manuscript.
See the scope table in the verification README.
-/

noncomputable section
open Matrix
open scoped BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

section Projection

variable {𝕜 V : Type*} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]

/-- Orthogonal splitting in a real or complex inner product space. -/
theorem split (P : V → V) (X : V)
    (orth : inner 𝕜 (P X) (X - P X) = 0) :
    ‖P X‖ ^ 2 + ‖X - P X‖ ^ 2 = ‖X‖ ^ 2 := by
  have h := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ orth
  rw [show P X + (X - P X) = X by abel] at h
  simpa only [pow_two] using h.symm

/-- Independent projectors are allowed at the two times. -/
theorem conservation (P Q : V → V) (X Y : V)
    (hx : inner 𝕜 (P X) (X - P X) = 0)
    (hy : inner 𝕜 (Q Y) (Y - Q Y) = 0) (h : ‖Y‖ = ‖X‖) :
    ‖Q Y‖ ^ 2 + ‖Y - Q Y‖ ^ 2 = ‖P X‖ ^ 2 + ‖X - P X‖ ^ 2 := by
  rw [split Q Y hy, split P X hx, h]

end Projection

namespace Kraus
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]
abbrev Mat (ι : Type*) := Matrix ι ι ℂ

def channel (K : α → Mat ι) (X : Mat ι) : Mat ι :=
  ∑ a, K a * X * (K a)ᴴ

def HS (X : Mat ι) : ℂ := (X * Xᴴ).trace

def flat (ι : Type*) : Mat ι := Matrix.of fun _ _ => 1

def diag (p : ι → ℝ) : Mat ι := Matrix.diagonal fun i => (p i : ℂ)

def TP (K : α → Mat ι) : Prop := ∑ a, (K a)ᴴ * K a = 1

variable (K : α → Mat ι)

omit [DecidableEq ι] in
lemma channel_adj (X : Mat ι) : (channel K X)ᴴ = channel K Xᴴ := by
  simp only [channel, Matrix.conjTranspose_sum, Matrix.conjTranspose_mul,
    Matrix.conjTranspose_conjTranspose, Matrix.mul_assoc]

lemma tr_eq (tp : TP K) (X : Mat ι) : (channel K X).trace = X.trace := by
  unfold channel
  rw [Matrix.trace_sum]
  calc
    _ = ∑ a, ((K a)ᴴ * K a * X).trace :=
      Finset.sum_congr rfl (fun a _ => Matrix.trace_mul_cycle (K a) X (K a)ᴴ)
    _ = _ := by rw [← Matrix.trace_sum, ← Matrix.sum_mul, show (∑ a, (K a)ᴴ * K a) = 1 from tp,
      Matrix.one_mul]

/-- The identity probe forces unitality from trace preservation and one scalar. -/
lemma unital (tp : TP K) (h : HS (channel K 1) = HS (1 : Mat ι)) :
    channel K 1 = 1 := by
  unfold HS at h
  rw [Matrix.conjTranspose_one, Matrix.mul_one] at h
  apply sub_eq_zero.mp
  apply Matrix.trace_mul_conjTranspose_self_eq_zero_iff.mp
  rw [Matrix.conjTranspose_sub, Matrix.conjTranspose_one,
    Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_one, Matrix.one_mul,
    Matrix.trace_sub, Matrix.trace_sub, Matrix.trace_sub, h,
    channel_adj, Matrix.conjTranspose_one, tr_eq K tp]
  abel

/-- The difference of two matrices is a sum of squares, without diagonalization. -/
lemma defect (hu : channel K 1 = 1) (X : Mat ι) :
    (∑ a, (channel K X * K a - K a * X) * (channel K X * K a - K a * X)ᴴ) =
    channel K (X * Xᴴ) - channel K X * (channel K X)ᴴ := by
  have h1 : ∑ a, K a * (K a)ᴴ = 1 := by simpa [channel] using hu
  let Y := channel K X
  calc
    _ = ∑ a, (Y * (K a * (K a)ᴴ) * Yᴴ - Y * (K a * Xᴴ * (K a)ᴴ)
        - (K a * X * (K a)ᴴ) * Yᴴ + K a * (X * Xᴴ) * (K a)ᴴ) := by
      apply Finset.sum_congr rfl
      intro a _
      change (Y * K a - K a * X) * (Y * K a - K a * X)ᴴ = _
      simp only [Matrix.conjTranspose_sub, Matrix.conjTranspose_mul]
      noncomm_ring
    _ = Y * (∑ a, K a * (K a)ᴴ) * Yᴴ - Y * channel K Xᴴ
          - channel K X * Yᴴ + channel K (X * Xᴴ) := by
      simp only [channel, Matrix.sum_mul, Matrix.mul_sum, Finset.sum_sub_distrib,
        Finset.sum_add_distrib]
    _ = _ := by
      rw [h1, Matrix.mul_one, ← channel_adj]
      dsimp only [Y]
      abel

/-- Equality of squared intensity forces each Kraus matrix to intertwine X. -/
lemma intertwines (tp : TP K) (hu : channel K 1 = 1) (X : Mat ι)
    (hx : HS (channel K X) = HS X) (a : α) :
    channel K X * K a = K a * X := by
  let Z := fun b => channel K X * K b - K b * X
  have zero : ∑ b, (Z b * (Z b)ᴴ).trace = 0 := by
    unfold HS at hx
    dsimp only [Z]
    rw [← Matrix.trace_sum, defect K hu, Matrix.trace_sub, tr_eq K tp, hx, sub_self]
  have hn : ∀ b ∈ Finset.univ, 0 ≤ (Z b * (Z b)ᴴ).trace :=
    fun b _ => (Matrix.posSemidef_self_mul_conjTranspose (Z b)).trace_nonneg
  have each := (Finset.sum_eq_zero_iff_of_nonneg hn).mp zero a (Finset.mem_univ a)
  exact sub_eq_zero.mp (Matrix.trace_mul_conjTranspose_self_eq_zero_iff.mp each)

lemma pair_commutes (tp : TP K) (hu : channel K 1 = 1)
    (X : Mat ι) (herm : Xᴴ = X) (hx : HS (channel K X) = HS X) (a b : α) :
    X * ((K a)ᴴ * K b) = (K a)ᴴ * K b * X := by
  have h := congrArg Matrix.conjTranspose (intertwines K tp hu X hx a)
  rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_mul, channel_adj, herm] at h
  rw [← Matrix.mul_assoc, ← h, Matrix.mul_assoc, intertwines K tp hu X hx b, Matrix.mul_assoc]

omit [Fintype ι] in
lemma diag_adj (p : ι → ℝ) : (diag p)ᴴ = diag p := by
  ext i j
  by_cases e : i = j
  · subst j
    simp [diag]
  · simp [diag, Matrix.diagonal_apply_ne _ e, Matrix.diagonal_apply_ne _ (Ne.symm e)]

omit [Fintype ι] [DecidableEq ι] in
lemma flat_adj : (flat ι)ᴴ = flat ι := by
  ext i j
  simp [flat]

/-- A simple diagonal matrix and an all-ones matrix have scalar joint commutant. -/
theorem scalar_of_commutes [Nonempty ι] (p : ι → ℝ) (hp : Function.Injective p)
    (C : Mat ι) (hd : diag p * C = C * diag p)
    (hf : flat ι * C = C * flat ι) : ∃ z : ℂ, C = z • (1 : Mat ι) := by
  have off : ∀ i j, i ≠ j → C i j = 0 := by
    intro i j hij
    have hh := congrArg (fun M : Mat ι => M i j) hd
    simp only [diag, Matrix.diagonal_mul, Matrix.mul_diagonal] at hh
    have ne : (p i : ℂ) ≠ (p j : ℂ) := by exact_mod_cast hp.ne hij
    exact (mul_eq_zero.mp (show ((p i : ℂ) - (p j : ℂ)) * C i j = 0 by
      rw [sub_mul, hh, mul_comm, sub_self])).resolve_left (sub_ne_zero.mpr ne)
  obtain ⟨k⟩ := ‹Nonempty ι›
  refine ⟨C k k, ?_⟩
  ext i j
  by_cases h : i = j
  · subst j
    have hh := congrArg (fun M : Mat ι => M k i) hf
    simp [flat, Matrix.mul_apply] at hh
    have col : ∑ l, C l i = C i i := Finset.sum_eq_single_of_mem i
      (Finset.mem_univ i) (fun j _ hji => off j i hji)
    have row : ∑ l, C k l = C k k := Finset.sum_eq_single_of_mem k
      (Finset.mem_univ k) (fun j _ hjk => off k j (Ne.symm hjk))
    rw [col, row] at hh
    simpa using hh
  · simp [h, off i j h]


lemma normalize_one (A : Mat ι) [Nonempty ι] (ha : A ≠ 0)
    (z : ℂ) (hz : Aᴴ * A = z • (1 : Mat ι)) :
    ∃ c : ℂ, (c • A)ᴴ * (c • A) = 1 := by
  have zn : z ≠ 0 := by
    intro e
    have hh : Aᴴ * A = 0 := by simpa [e] using hz
    exact ha (Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp (by rw [hh]; simp))
  obtain ⟨i⟩ := ‹Nonempty ι›
  have z0 : 0 ≤ z := by
    have hd : 0 ≤ (Aᴴ * A) i i := by
      simp only [Matrix.mul_apply, Matrix.conjTranspose_apply]
      exact Finset.sum_nonneg fun _ _ => star_mul_self_nonneg _
    simpa [hz] using hd
  obtain ⟨zr, zi⟩ := Complex.nonneg_iff.mp z0
  let r : ℂ := (Real.sqrt z.re : ℂ)
  have r2 : r * r = z := by
    change (Real.sqrt z.re : ℂ) * (Real.sqrt z.re : ℂ) = z
    rw [← Complex.ofReal_mul, ← sq, Real.sq_sqrt zr]
    exact Complex.ext rfl zi
  have rn : r ≠ 0 := by
    intro h
    exact zn (by rw [← r2, h, zero_mul])
  refine ⟨r⁻¹, ?_⟩
  have starinv : star (r⁻¹) = r⁻¹ := by simp [r]
  have unit : r⁻¹ * r⁻¹ * z = 1 := by rw [← r2]; field_simp
  rw [Matrix.conjTranspose_smul, starinv, Matrix.smul_mul, Matrix.mul_smul, hz,
    smul_smul, smul_smul, unit, one_smul]

/-- Three-probe certification for HS intensity on I, D, and the matrix of ones. -/
theorem three_probe [Nonempty ι] (p : ι → ℝ) (hp : Function.Injective p)
    (tp : TP K) (hi : HS (channel K 1) = HS (1 : Mat ι))
    (hd : HS (channel K (diag p)) = HS (diag p))
    (hf : HS (channel K (flat ι)) = HS (flat ι)) :
    ∃ U : Mat ι, Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧ ∀ X, channel K X = U * X * Uᴴ := by
  have hu := unital K tp hi
  have scalar : ∀ a b, ∃ z : ℂ, (K a)ᴴ * K b = z • (1 : Mat ι) :=
    fun a b => scalar_of_commutes p hp _
      (pair_commutes K tp hu _ (diag_adj p) hd a b)
      (pair_commutes K tp hu _ flat_adj hf a b)
  have every (a : α) (X : Mat ι) : channel K X * K a = K a * X := by
    have hc (b : α) : X * ((K b)ᴴ * K a) = (K b)ᴴ * K a * X := by
      obtain ⟨z, hz⟩ := scalar b a
      rw [hz, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one]
    calc
      _ = ∑ b, K b * (X * ((K b)ᴴ * K a)) := by
        simp only [channel, Matrix.sum_mul, Matrix.mul_assoc]
      _ = ∑ b, K b * ((K b)ᴴ * K a * X) := Finset.sum_congr rfl (fun b _ => by rw [hc b])
      _ = channel K 1 * K a * X := by
        simp only [channel, Matrix.sum_mul, Matrix.mul_assoc, Matrix.mul_one]
      _ = _ := by rw [hu, Matrix.one_mul]
  have nonzero : ∃ a, K a ≠ 0 := by
    by_contra! h
    simp [channel, h] at hu
  obtain ⟨a, ha⟩ := nonzero
  obtain ⟨z, hz⟩ := scalar a a
  obtain ⟨c, hc⟩ := normalize_one (K a) ha z hz
  let U := c • K a
  have hleft : Uᴴ * U = 1 := hc
  have hright : U * Uᴴ = 1 := Matrix.mul_eq_one_comm.mp hleft
  refine ⟨U, hleft, hright, ?_⟩
  intro X
  have huX : channel K X * U = U * X := by
    dsimp only [U]
    rw [Matrix.mul_smul, Matrix.smul_mul, every]
  rw [← huX, Matrix.mul_assoc, hright, Matrix.mul_one]

omit [DecidableEq ι] in
lemma remove_scale (X : Mat ι) (t : ℂ) (ht : t ≠ 0)
    (h : HS (channel K (t • X)) = HS (t • X)) :
    HS (channel K X) = HS X := by
  have act : channel K (t • X) = t • channel K X := by
    simp only [channel, Matrix.mul_smul, Matrix.smul_mul, Finset.smul_sum]
  rw [act] at h
  simp only [HS, Matrix.conjTranspose_smul, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.trace_smul, smul_eq_mul] at h
  exact mul_left_cancel₀ ht (mul_left_cancel₀ (star_ne_zero.mpr ht) h)

/-- Equation (5), including the normalized identity and all-ones matrix. -/
theorem normalized_three_probe [Nonempty ι] (p : ι → ℝ) (hp : Function.Injective p)
    (tp : TP K) (hi : HS (channel K ((Fintype.card ι : ℂ)⁻¹ • (1 : Mat ι))) =
      HS ((Fintype.card ι : ℂ)⁻¹ • (1 : Mat ι)))
    (hd : HS (channel K (diag p)) = HS (diag p))
    (hf : HS (channel K ((Fintype.card ι : ℂ)⁻¹ • flat ι)) =
      HS ((Fintype.card ι : ℂ)⁻¹ • flat ι)) :
    ∃ U : Mat ι, Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧ ∀ X, channel K X = U * X * Uᴴ := by
  have hn : (Fintype.card ι : ℂ)⁻¹ ≠ 0 :=
    inv_ne_zero (Nat.cast_ne_zero.mpr (Fintype.card_ne_zero))
  exact three_probe K p hp tp (remove_scale K _ _ hn hi) hd (remove_scale K _ _ hn hf)

/-- Converse statement on all matrices, hence in particular every density matrix. -/
theorem conjugation_hs (U : Mat ι) (h : Uᴴ * U = 1) (X : Mat ι) :
    HS (U * X * Uᴴ) = HS X := by
  unfold HS
  rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose, Matrix.conjTranspose_mul]
  calc
    _ = (U * X * (Uᴴ * U) * Xᴴ * Uᴴ).trace := by simp only [Matrix.mul_assoc]
    _ = _ := by
      rw [h, Matrix.mul_one, Matrix.trace_mul_cycle, ← Matrix.mul_assoc, h, Matrix.one_mul]

end Kraus

namespace Probe

/-- Scalar response and its derivative, Eq. (2) and Eq. (6). -/
def f (c x : ℝ) : ℝ := x^2 / (1 + c*x^2)
def fp (c x : ℝ) : ℝ := 2*x / (1 + c*x^2)^2
def num (c x y : ℝ) : ℝ := 1 - 2*c*x*y - c^2*(x*y)*(x^2+x*y+y^2)
def den (c x y : ℝ) : ℝ := (1+c*x^2)^2 * (1+c*y^2)^2
def slope (c x y : ℝ) : ℝ := num c x y / den c x y
def lower (c : ℝ) : ℝ := ((1+c/4)*(1-3*c/4))/(1+c)^2

lemma denom_pos {c : ℝ} (hc : 0 ≤ c) (x : ℝ) : 0 < 1+c*x^2 := by positivity

theorem detector_derivative {c : ℝ} (hc : 0 ≤ c) (x : ℝ) :
    HasDerivAt (f c) (fp c x) x := by
  have he : HasDerivAt (fun v : ℝ => v^2) (2*x) x := by
    simpa using (hasDerivAt_id' x).pow 2
  have hd := ((he.const_mul c).const_add 1)
  have hv := he.div hd (denom_pos hc x).ne'
  unfold f fp
  convert hv using 1
  ring

theorem difference {c : ℝ} (hc : 0 ≤ c) (x y : ℝ) :
    fp c x - fp c y = 2*(x-y)*slope c x y := by
  have hx := denom_pos hc x
  have hy := denom_pos hc y
  unfold fp slope num den
  field_simp
  ring

/-- Nonnegative remainder in the derivative comparison on the simplex. -/
theorem slope_bound {c x y : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hs : x+y ≤ 1) :
    lower c + c*(x-y)^2/(2*(1+c)^2) ≤ slope c x y := by
  have hs2 : (x+y)^2 ≤ 1 := by nlinarith
  have hp : 0 ≤ x*y := mul_nonneg hx hy
  have hp4 : x*y ≤ 1/4 := by nlinarith [sq_nonneg (x-y)]
  have hq : x*y*(x^2+x*y+y^2) ≤ 3/16 := by
    nlinarith [mul_le_mul_of_nonneg_left hs2 hp, mul_nonneg (show 0 ≤ 1/4-x*y by linarith)
      (show 0 ≤ 3/4-x*y by linarith)]
  have hb : (1+c/4)*(1-3*c/4) + c*(x-y)^2/2 ≤ num c x y := by
    unfold num
    nlinarith [mul_le_mul_of_nonneg_left hq (sq_nonneg c),
      mul_le_mul_of_nonneg_left hs2 hc]
  have hcp : c*(x*y) ≤ 1/3 := by
    nlinarith [mul_le_mul_of_nonneg_left hp4 hc]
  have hd0 : (1+c*x^2)*(1+c*y^2) ≤ 1+c := by
    nlinarith [mul_le_mul_of_nonneg_left hs2 hc,
      mul_nonneg (mul_nonneg hc hp) (show 0 ≤ 2-c*(x*y) by linarith)]
  have dd : den c x y ≤ (1+c)^2 := by
    unfold den
    rw [← mul_pow]
    exact pow_le_pow_left₀ (by positivity) hd0 2
  have ha : 0 ≤ (1+c/4)*(1-3*c/4) + c*(x-y)^2/2 :=
    add_nonneg (mul_nonneg (by positivity) (by linarith)) (by positivity)
  have d0 : 0 < den c x y := by unfold den; positivity
  unfold lower slope
  calc
    _ = ((1+c/4)*(1-3*c/4) + c*(x-y)^2/2)/(1+c)^2 := by
      have hf : 0 < 1 + c := by positivity
      field_simp
    _ ≤ _ := div_le_div₀ (ha.trans hb) hb d0 dd

theorem strict_order {c x y : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hs : x+y ≤ 1) (hyx : y < x) :
    fp c y < fp c x := by
  have hpos : 0 < slope c x y := by
    apply lt_of_lt_of_le _ (slope_bound hc ht hx hy hs)
    rcases hc.eq_or_lt with h|h
    · subst c
      norm_num [lower]
    · have hn : 0 ≤ lower c := div_nonneg
        (mul_nonneg (by positivity) (by linarith)) (by positivity)
      have hxy : 0 < x-y := sub_pos.mpr hyx
      exact add_pos_of_nonneg_of_pos hn (by positivity)
  rw [← sub_pos, difference hc]
  exact mul_pos (mul_pos (by norm_num) (sub_pos.mpr hyx)) hpos

/-- Universal rational identities behind both qubit counterexamples. -/
theorem qubit_uniform {c : ℝ} (hc : 0 ≤ c) (z : ℝ) :
    (2*(1+c/4)*(1+c*(1/2+z)^2)*(1+c*(1/2-z)^2)) *
      (f c (1/2+z) + f c (1/2-z) - 2*f c (1/2)) = z^2*(4-3*c+4*c*z^2) := by
  have ha := denom_pos hc (1/2+z)
  have hb := denom_pos hc (1/2-z)
  have hd := denom_pos hc (1/2)
  unfold f
  field_simp
  ring

theorem qubit_pure {c : ℝ} (hc : 0 ≤ c) (x : ℝ) :
    ((1+c)*(1+c*x^2)*(1+c*(1-x)^2)) * (f c x+f c (1-x)-f c 1) =
      (x*(1-x))*(c*(c+2)*(x*(1-x))-2) := by
  have ha := denom_pos hc x
  have hb := denom_pos hc (1-x)
  have hd := denom_pos hc 1
  unfold f
  field_simp
  ring

end Probe


namespace Geometry

/-- At one point, a change of sensitivity by a ratio b. Equation (3). -/
def response (v : ℝ) := v^2 / (1 + v^2)

theorem rescale (v b : ℝ) :
    response (b^2 * v) = b^4 * response v / (1 + (b^4-1) * response v) := by
  have h1 : 0 < 1 + v^2 := by positivity
  have h2 : 0 < 1 + (b^2*v)^2 := by positivity
  have he : 1 + (b^4-1) * response v = (1+(b^2*v)^2)/(1+v^2) := by
    unfold response
    field_simp
    ring
  rw [he]
  unfold response
  field_simp

/-- In the cluster model, the orbital spin measurement gives the mass
    without requiring a time at infinity. Eq. (23). -/
theorem spin_mass {G m r q v ω : ℝ} (hg : 0 < G) (hr : 0 < r)
    (hw : G*m/r < 1/6) (hq : q^2 = 1-2*(G*m/r))
    (hv : v^2 = (G*m/r)/(1-2*(G*m/r))) (ho : ω^2 = q^2*(1-v^2)) :
    r*(1-ω^2)/(3*G) = m := by
  have hu : 0 < 1-2*(G*m/r) := by linarith
  have hi : ω^2 = 1-3*(G*m/r) := by
    rw [ho, hq, hv, mul_sub, mul_one, mul_div_cancel₀ _ hu.ne']
    ring
  rw [hi]
  field_simp
  ring

/-- The pointwise inequality used after the last threshold crossing, §15. -/
theorem falling_bound {y : ℝ} (hy : 0 ≤ y) (hb : y ≤ 3) :
    2/27 * y^2 ≤ 2*y^2 / (9+2*y^2) := by
  apply (le_div_iff₀ (by positivity : 0 < 9+2*y^2)).mpr
  have hs : y^2 ≤ 9 := by nlinarith
  nlinarith [mul_nonneg (sq_nonneg y) (sub_nonneg.mpr hs)]

/-- Dimensionless mass of the logarithmic example in Eq. (28). -/
def Z (x : ℝ) := x^2/(1+x^2)
def L (x : ℝ) := 1+Real.log (1+x^2)
def profile (x : ℝ) := x*Z x/L x

theorem log_bound {x : ℝ} (hx : 0 < x) : Z x ≤ Real.log (1+x^2) := by
  have h : 0 < 1+x^2 := by positivity
  have hlog := Real.log_le_sub_one_of_pos (inv_pos.mpr h)
  rw [Real.log_inv] at hlog
  unfold Z
  have hid : x^2/(1+x^2) = 1-(1+x^2)⁻¹ := by field_simp; ring
  rw [hid]
  linarith

theorem slope_positive {x : ℝ} (hx : 0 < x) :
    0 < 3-2*Z x*(1+1/(L x)) := by
  have hz : 0 < Z x := by unfold Z; positivity
  have hz' : Z x < 1 := by
    unfold Z
    rw [div_lt_iff₀ (by positivity : 0 < 1+x^2)]
    linarith
  have hl : 1+Z x ≤ L x := by unfold L; linarith [log_bound hx]
  have hl' : 0 < L x := by linarith
  have hm : 0 < (3-2*Z x)*(L x)-(2*Z x) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hl) (show 0 ≤ 3-2*Z x by linarith),
      mul_pos (sub_pos.mpr hz') (show 0 < 2*Z x+3 by linarith)]
  apply pos_of_mul_pos_right _ hl'.le
  field_simp
  linarith

open Filter Topology in
/-- The actual mass in (28) is unbounded, even for a fixed length and mass unit. -/
theorem profile_diverges : Tendsto profile atTop atTop := by
  have hlog : Tendsto (fun x : ℝ => Real.log x / x) atTop (𝓝 0) := by
    simpa using Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero
  have hsmall : Tendsto (fun x : ℝ => (1+Real.log 2 + 2*Real.log x)/x)
      atTop (𝓝 0) := by
    have hone : Tendsto (fun x : ℝ => 1 / x) atTop (𝓝 0) := by
      simpa using Real.tendsto_pow_log_div_mul_add_atTop 1 0 0 one_ne_zero
    have h := (hone.const_mul (1+Real.log 2)).add (hlog.const_mul 2)
    simpa only [add_div, ← mul_div_assoc, mul_one, mul_zero, add_zero] using h
  apply tendsto_atTop.2
  intro b
  let B := |b|+1
  have hp : 0 < B := by unfold B; positivity
  filter_upwards [eventually_ge_atTop (1 : ℝ),
    hsmall.eventually (gt_mem_nhds (show 0 < 1/(2*B) by positivity))] with x hx he
  have hxp : 0 < x := by linarith
  have hz : (1:ℝ)/2 ≤ Z x := by
    unfold Z
    rw [le_div_iff₀ (by positivity : 0 < 1+x^2)]
    nlinarith
  have hl : 0 < L x := by unfold L; linarith [log_bound hxp]
  have hup : L x ≤ 1+Real.log 2 + 2*Real.log x := by
    have hh := Real.log_le_log (show (0:ℝ) < 1+x^2 by positivity)
      (show 1+x^2 ≤ 2*x^2 by nlinarith)
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_pow] at hh
    unfold L
    norm_num at hh
    linarith
  have hh := (div_lt_div_iff₀ hxp (show 0 < 2*B by positivity)).mp he
  have hB : b ≤ B := by unfold B; linarith [le_abs_self b]
  unfold profile
  apply hB.trans
  rw [le_div_iff₀ hl]
  nlinarith [mul_le_mul_of_nonneg_left hup hp.le, mul_le_mul_of_nonneg_left hz hxp.le]

end Geometry

namespace Probe
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def Prob (x : ι → ℝ) : Prop := (∀ i, 0 ≤ x i) ∧ ∑ i, x i = 1
def score (c : ℝ) (x : ι → ℝ) := ∑ i, f c (x i)

/-- The supporting inequality for the permutahedron of x. -/
theorem support {x z : ι → ℝ} {T : Matrix ι ι ℝ}
    (hT : T ∈ doublyStochastic ℝ ι) (hz : T *ᵥ x = z)
    (a : ι → ℝ) (ha : Monovary a x) :
    ∑ i, a i * z i ≤ ∑ i, a i * x i := by
  obtain ⟨w, hw, hsum, heq⟩ := exists_eq_sum_perm_of_mem_doublyStochastic hT
  rw [← hz, ← heq, Matrix.sum_mulVec]
  simp only [Matrix.smul_mulVec, Matrix.permMatrix_mulVec, Finset.sum_apply, Pi.smul_apply,
    smul_eq_mul, Function.comp_apply, Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ = ∑ σ, w σ * ∑ i, a i * x (σ i) := by
      apply Finset.sum_congr rfl
      intro σ _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intros
      ring
    _ ≤ ∑ σ, w σ * ∑ i, a i * x i := by
      apply Finset.sum_le_sum
      intro σ _
      exact mul_le_mul_of_nonneg_left
        (ha.sum_mul_comp_perm_le_sum_mul (σ := σ)) (hw σ)
    _ = _ := by rw [← Finset.sum_mul, hsum, one_mul]

/-- A strictly ordering normal exposes a single point.  No positive lower
bound on distinct spectral gaps is assumed. -/
theorem exposed [Nonempty ι] {x z g : ι → ℝ} {T : Matrix ι ι ℝ}
    (hx : Prob x) (hT : T ∈ doublyStochastic ℝ ι) (hz : T *ᵥ x = z)
    (horder : Monovary z x) (hg : ∀ i j, x i < x j → g i < g j)
    (heq : (∑ i, g i * (z i - x i)) = 0) : x = z := by
  let gap : ι × ι → ℝ := fun ij =>
    if x ij.1 < x ij.2 then g ij.2 - g ij.1 else 1
  obtain ⟨p, _, hmin⟩ := Finset.exists_min_image Finset.univ gap Finset.univ_nonempty
  have hp : 0 < gap p := by
    unfold gap
    split
    · exact sub_pos.mpr (hg _ _ ‹_›)
    · exact one_pos
  have hsub : Monovary (fun i => g i - gap p * x i) x := by
    intro i j hij
    have hu : x j ≤ 1 := by
      rw [← hx.2]
      exact Finset.single_le_sum (fun k _ => hx.1 k) (Finset.mem_univ _)
    have hm := hmin (i,j) (Finset.mem_univ _)
    simp only [gap, if_pos hij] at hm
    change gap p ≤ g j - g i at hm
    linarith [mul_le_mul_of_nonneg_left hu hp.le, mul_nonneg hp.le (hx.1 i)]
  have h1 := support hT hz _ hsub
  simp only [sub_mul, mul_assoc, Finset.sum_sub_distrib, ← Finset.mul_sum] at h1
  simp only [mul_sub, Finset.sum_sub_distrib] at heq
  have h2 : (∑ i, x i * x i) ≤ ∑ i, x i * z i := by
    exact le_of_mul_le_mul_left (by linarith) hp
  have h3 := support hT hz z horder
  have h4 : ∑ i, (x i - z i)^2 ≤ 0 := by
    simp only [sub_sq]
    simp only [pow_two, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, ← Finset.mul_sum]
    simp_rw [show ∀ i, z i * x i = x i * z i from fun i => mul_comm _ _] at h3
    linarith
  funext i
  have hi : (x i - z i)^2 ≤ 0 :=
    (Finset.single_le_sum (f := fun j => (x j - z j)^2)
      (fun j _ => sq_nonneg _) (Finset.mem_univ i)).trans h4
  nlinarith [sq_nonneg (x i - z i)]

/-- Equality case of Lemma 1, independently proved by Rolle's theorem
and Birkhoff's theorem.  Monovary expresses simultaneous spectral ordering. -/
theorem spectral_rigidity [Nonempty ι] {c : ℝ} {x z : ι → ℝ} {T : Matrix ι ι ℝ}
    (hc : 0 ≤ c) (ht : c ≤ 4/3) (hx : Prob x) (hz : Prob z)
    (hT : T ∈ doublyStochastic ℝ ι) (hmap : T *ᵥ x = z)
    (ho : Monovary z x) (hf : score c z = score c x) : x = z := by
  let w := fun (t : ℝ) i => (1-t)*x i + t*z i
  let A := fun t => score c (w t)
  let Ap := fun t => ∑ i, fp c (w t i) * (z i - x i)
  have hder (t : ℝ) : HasDerivAt A (Ap t) t := by
    apply HasDerivAt.fun_sum (A := fun i t => f c (w t i))
    intro i _
    have hline : HasDerivAt (fun u => w u i) (z i - x i) t := by
      convert (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).mul_const (x i)).add
        ((hasDerivAt_id' t).mul_const (z i)) using 1
      ring
    exact (detector_derivative hc (w t i)).comp t hline
  have hcont : Continuous A := continuous_iff_continuousAt.mpr
    (fun t => (hder t).continuousAt)
  obtain ⟨t, ⟨ht0,ht1⟩, h⟩ := exists_hasDerivAt_eq_slope A Ap
    (show (0:ℝ) < 1 by norm_num) hcont.continuousOn (fun t _ => hder t)
  have h0 : A 0 = score c x := by simp [A,w]
  have h1 : A 1 = score c z := by simp [A,w]
  rw [h0,h1,hf,sub_self,zero_div] at h
  refine exposed (g := fun i => fp c (w t i)) hx hT hmap ho ?_ h
  intro i j hij
  have hpos : 0 < 1-t := sub_pos.mpr ht1
  have hnn (k) : 0 ≤ w t k :=
    add_nonneg (mul_nonneg hpos.le (hx.1 k)) (mul_nonneg ht0.le (hz.1 k))
  have hsum : ∑ k, w t k = 1 := by
    simp only [w, Finset.sum_add_distrib, ← Finset.mul_sum, hx.2, hz.2]
    ring
  have hne : j ≠ i := by intro e; subst j; exact lt_irrefl _ hij
  have hpair : w t j + w t i ≤ 1 := by
    have he := Finset.sum_le_sum_of_subset_of_nonneg
      (f := w t) (Finset.subset_univ ({j,i} : Finset ι)) (fun k _ _ => hnn k)
    simpa [hne,hsum] using he
  exact strict_order hc ht (hnn j) (hnn i) hpair (add_lt_add_of_lt_of_le
    (mul_lt_mul_of_pos_left hij hpos) (mul_le_mul_of_nonneg_left (ho hij) ht0.le))

end Probe

namespace Kraus

open Probe
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]

/-- Input and output bases are chosen independently. -/
def changeBasis (K : α → Mat ι) (V W : Mat ι) := fun a => Wᴴ * K a * V

omit [DecidableEq ι] in
lemma changeBasis_apply (K : α → Mat ι) (V W X : Mat ι) :
    channel (changeBasis K V W) X = Wᴴ * channel K (V * X * Vᴴ) * W := by
  simp only [channel, changeBasis, Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
    Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_assoc]

lemma changeBasis_tp (K : α → Mat ι) {V W : Mat ι} (tp : TP K)
    (hv : Vᴴ * V = 1) (hw : W * Wᴴ = 1) : TP (changeBasis K V W) := by
  unfold TP
  calc
    _ = ∑ a, Vᴴ * ((K a)ᴴ * (W * Wᴴ) * K a) * V := by
      simp only [changeBasis, Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
        Matrix.mul_assoc]
    _ = _ := by
      unfold TP at tp
      rw [← Matrix.sum_mul, ← Matrix.mul_sum]
      simp only [hw, Matrix.mul_one, tp, hv]

lemma changeBasis_uni (K : α → Mat ι) {V W : Mat ι} (hu : channel K 1 = 1)
    (hv : V * Vᴴ = 1) (hw : Wᴴ * W = 1) : channel (changeBasis K V W) 1 = 1 := by
  rw [changeBasis_apply, Matrix.mul_one, hv, hu, Matrix.mul_one, hw]

omit [DecidableEq ι] in
def transition (K : α → Mat ι) : Matrix ι ι ℝ :=
  Matrix.of fun i j => ∑ a, Complex.normSq (K a i j)

lemma transition_map (K : α → Mat ι) (x : ι → ℝ) (i : ι) :
    ((transition K *ᵥ x) i : ℂ) = channel K (diag x) i i := by
  simp only [Matrix.mulVec, dotProduct, transition, Matrix.of_apply, Finset.sum_mul,
    Complex.ofReal_sum, Complex.ofReal_mul, ← Complex.mul_conj, channel,
    Matrix.sum_apply, Matrix.mul_apply, diag, Matrix.conjTranspose_apply]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro j _
  simp only [Matrix.diagonal_apply, mul_ite, ite_mul, mul_zero, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
    if_true, Complex.star_def]
  ring

lemma transition_doubly (K : α → Mat ι) (tp : TP K) (hu : channel K 1 = 1) :
    transition K ∈ doublyStochastic ℝ ι := by
  refine mem_doublyStochastic.mpr ⟨fun i j => Finset.sum_nonneg
    (fun a _ => Complex.normSq_nonneg _), ?_, ?_⟩
  · funext i
    apply Complex.ofReal_injective
    rw [transition_map]
    have hdiag : diag (1 : ι → ℝ) = 1 := by
      ext j k
      simp [diag, Matrix.diagonal_apply, Matrix.one_apply]
    rw [hdiag, hu]
    simp
  · funext j
    apply Complex.ofReal_injective
    unfold TP at tp
    have h := congrArg (fun M : Mat ι => M j j) tp
    simp only [Matrix.sum_apply, Matrix.mul_apply, Matrix.conjTranspose_apply,
      Matrix.one_apply_eq, Complex.star_def] at h
    simp only [Matrix.vecMul, dotProduct, transition, Matrix.of_apply, Pi.one_apply,
      one_mul, Complex.ofReal_sum, ← Complex.mul_conj, Complex.ofReal_one]
    rw [Finset.sum_comm]
    simpa only [mul_comm] using h

/-- A spectrum is given by an explicit unitary diagonalization. -/
def Spectrum (X : Mat ι) (x : ι → ℝ) :=
  Prob x ∧ ∃ V : Mat ι, Vᴴ * V = 1 ∧ V * Vᴴ = 1 ∧ X = V * diag x * Vᴴ

def Preserved (c : ℝ) (X Y : Mat ι) :=
  ∃ x z, Spectrum X x ∧ Spectrum Y z ∧ Monovary z x ∧ score c z = score c x

lemma spectrum_hs {X : Mat ι} {x : ι → ℝ} (hx : Spectrum X x) :
    HS X = HS (diag x) := by
  obtain ⟨_,V,hv,_,rfl⟩ := hx
  exact conjugation_hs V hv _

lemma spectrum_map (K : α → Mat ι) {V W X : Mat ι} {x z : ι → ℝ}
    (hw : Wᴴ * W = 1) (ei : X = V * diag x * Vᴴ)
    (eo : channel K X = W * diag z * Wᴴ) :
    transition (changeBasis K V W) *ᵥ x = z := by
  funext i
  apply Complex.ofReal_injective
  rw [transition_map, changeBasis_apply, ← ei, eo, ← Matrix.mul_assoc, ← Matrix.mul_assoc,
    hw, Matrix.one_mul, Matrix.mul_assoc, hw, Matrix.mul_one]
  simp [diag]

theorem hs_from_response [Nonempty ι] (K : α → Mat ι) {c : ℝ} (hc : 0 ≤ c)
    (ht : c ≤ 4/3) (tp : TP K) (hu : channel K 1 = 1) (X : Mat ι)
    (hf : Preserved c X (channel K X)) : HS (channel K X) = HS X := by
  obtain ⟨x,z,hx,hz,ho,he⟩ := hf
  rw [spectrum_hs hx,spectrum_hs hz]
  obtain ⟨hp,V,hv,hv',ei⟩ := hx
  obtain ⟨hp',W,hw,hw',eo⟩ := hz
  have ht' := transition_doubly _ (changeBasis_tp K tp hv hw') (changeBasis_uni K hu hv' hw)
  rw [spectral_rigidity hc ht hp hp' ht' (spectrum_map K hw ei eo) ho he]

def mixed (ι : Type*) [Fintype ι] [DecidableEq ι] : Mat ι :=
  (Fintype.card ι : ℂ)⁻¹ • (1 : Mat ι)

lemma uniform_spectrum {x : ι → ℝ} (hx : Spectrum (mixed ι) x) (i : ι) :
    x i = (Fintype.card ι : ℝ)⁻¹ := by
  obtain ⟨_,V,hv,_,he⟩ := hx
  have e : diag x = mixed ι := calc
    _ = Vᴴ * (V * diag x * Vᴴ) * V := by
      rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hv, Matrix.one_mul,
        Matrix.mul_assoc, hv, Matrix.mul_one]
    _ = _ := by rw [← he, mixed, Matrix.mul_smul, Matrix.mul_one,
      Matrix.smul_mul, hv]
  apply Complex.ofReal_injective
  simpa [diag, mixed] using congrArg (fun M : Mat ι => M i i) e

theorem mixed_hs [Nonempty ι] {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) {Y : Mat ι}
    (hf : Preserved c (mixed ι) Y) : HS Y = HS (mixed ι) := by
  obtain ⟨x,z,hx,hz,_,he⟩ := hf
  let T : Matrix ι ι ℝ := Matrix.of fun _ _ => (Fintype.card ι : ℝ)⁻¹
  have hcard : (Fintype.card ι : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have ht' : T ∈ doublyStochastic ℝ ι := by
    apply mem_doublyStochastic.mpr
    refine ⟨fun _ _ => by dsimp [T]; positivity, ?_, ?_⟩
    · funext i
      simp [T,Matrix.mulVec,dotProduct,hcard]
    · funext i
      simp [T,Matrix.vecMul,dotProduct,hcard]
  have hm : T *ᵥ z = x := by
    funext i
    simp only [T, Matrix.mulVec,dotProduct, Matrix.of_apply,
      ← Finset.mul_sum]
    rw [hz.1.2, mul_one, uniform_spectrum hx i]
  have ho : Monovary x z := by
    intro i j _
    rw [uniform_spectrum hx i, uniform_spectrum hx j]
  have heq := spectral_rigidity hc ht hz.1 hx.1 ht' hm ho he.symm
  rw [spectrum_hs hx,spectrum_hs hz,heq]

/-- Theorem 2, forward direction. The three scalar comparisons are made
on normalized inputs, throughout the closed interval [0,4/3]. -/
theorem three_response [Nonempty ι] (K : α → Mat ι) {c : ℝ} (hc : 0 ≤ c)
    (ht : c ≤ 4/3) (p : ι → ℝ) (hp : Function.Injective p) (tp : TP K)
    (hi : Preserved c (mixed ι) (channel K (mixed ι)))
    (hd : Preserved c (diag p) (channel K (diag p)))
    (hf : Preserved c ((Fintype.card ι : ℂ)⁻¹ • flat ι)
      (channel K ((Fintype.card ι : ℂ)⁻¹ • flat ι))) :
    ∃ U : Mat ι, Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧ ∀ X, channel K X = U * X * Uᴴ := by
  have hi' := mixed_hs hc ht hi
  have hn : (Fintype.card ι : ℂ)⁻¹ ≠ 0 :=
    inv_ne_zero (Nat.cast_ne_zero.mpr (Fintype.card_ne_zero))
  have hu := unital K tp (remove_scale K _ _ hn hi')
  exact normalized_three_probe K p hp tp hi'
    (hs_from_response K hc ht tp hu _ hd) (hs_from_response K hc ht tp hu _ hf)

/-- For any spectral witness, conjugation preserves that spectrum and therefore
the response at every scale. -/
theorem conjugation_response {X : Mat ι} {x : ι → ℝ} (hx : Spectrum X x)
    {U : Mat ι} (hu : Uᴴ * U = 1) (c : ℝ) : Preserved c X (U * X * Uᴴ) := by
  refine ⟨x,x,hx,?_,fun _ _ h => h.le,rfl⟩
  obtain ⟨hp,V,hv,hv',rfl⟩ := hx
  have hu' := Matrix.mul_eq_one_comm.mp hu
  refine ⟨hp,U * V,?_,?_,?_⟩
  · rw [Matrix.conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Uᴴ, hu,
      Matrix.one_mul, hv]
  · rw [Matrix.conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc V,
      hv', Matrix.one_mul, hu']
  · simp only [Matrix.conjTranspose_mul, Matrix.mul_assoc]

end Kraus

namespace Probe

/-- Existence (not just the rational identity) of the first collision in §6. -/
theorem uniform_collision {c : ℝ} (lo : 4/3 < c) (hi : c < 2) :
    ∃ z : ℝ, 0 < z ∧ z < 1/2 ∧
      f c (1/2+z)+f c (1/2-z) = 2*f c (1/2) := by
  have hc : 0 < c := by linarith
  have hr : 0 < (3*c-4)/(4*c) := div_pos (by linarith) (by positivity)
  have hl : (3*c-4)/(4*c) < 1/4 := (div_lt_iff₀ (by positivity : 0 < 4*c)).mpr
    (by linarith)
  let z := Real.sqrt ((3*c-4)/(4*c))
  have hpos : 0 < z := Real.sqrt_pos.mpr hr
  have hsq : z^2 = (3*c-4)/(4*c) := Real.sq_sqrt hr.le
  have he : 4-3*c+4*c*z^2 = 0 := by rw [hsq]; field_simp; ring
  refine ⟨z,hpos,by nlinarith,sub_eq_zero.mp ?_⟩
  have eq := qubit_uniform hc.le z
  rw [he, mul_zero] at eq
  exact (mul_eq_zero.mp eq).resolve_left (by positivity)

/-- The second collision includes c = 2, where x = 1/2. -/
theorem pure_collision {c : ℝ} (lo : 2 ≤ c) :
    ∃ x : ℝ, 1/2 ≤ x ∧ x < 1 ∧ f c x+f c (1-x) = f c 1 := by
  have hc : 0 < c := by linarith
  have hd : 0 < c*(c+2) := by positivity
  have h8 : 8 ≤ c*(c+2) := by nlinarith
  have hle : 8/(c*(c+2)) ≤ 1 := (div_le_iff₀ hd).mpr (by linarith)
  have hp : 0 < 8/(c*(c+2)) := by positivity
  let r := Real.sqrt (1-8/(c*(c+2)))
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hs : r^2 = 1-8/(c*(c+2)) := Real.sq_sqrt (by linarith)
  have hl : r < 1 := by nlinarith
  let x := (1+r)/2
  have hx : x*(1-x) = 2/(c*(c+2)) := by
    dsimp only [x]
    rw [show 2/(c*(c+2)) = (8/(c*(c+2)))/4 by ring]
    nlinarith
  have he : c*(c+2)*(x*(1-x))-2 = 0 := by
    rw [hx, mul_div_cancel₀ _ hd.ne',sub_self]
  refine ⟨x,by unfold x; linarith,by unfold x; linarith,sub_eq_zero.mp ?_⟩
  have eq := qubit_pure hc.le x
  rw [he, mul_zero] at eq
  exact (mul_eq_zero.mp eq).resolve_left (by positivity)

end Probe

namespace Geometry
open Filter Topology

/-- Pointwise domination used to show the symmetric term is subleading. -/
theorem symmetric_majorant {s a : ℝ} (hs : 0 < s) (ha : 0 ≤ a) :
    response (s^2*a)/s^2 ≤ a/2 := by
  have h : ∀ v : ℝ, 0 ≤ v → response v ≤ v/2 := by
    intro v hv
    unfold response
    apply (div_le_iff₀ (by positivity : 0 < 1 + v^2)).mpr
    nlinarith [mul_nonneg hv (sq_nonneg (1-v))]
  rw [div_le_iff₀ (by positivity : 0 < s^2)]
  exact (h _ (mul_nonneg (sq_nonneg s) ha)).trans_eq (by ring)

/-- Given the two analytic limits of §§14.2–3, the total signal has
the same coefficient as the anisotropic one. -/
theorem total_limit {S O : ℝ → ℝ} {M : ℝ}
    (hs : Tendsto (fun s => s*S s) atTop (𝓝 0))
    (ho : Tendsto (fun s => s*O s) atTop (𝓝 M)) :
    Tendsto (fun s => s*(S s + O s)) atTop (𝓝 M) := by
  simpa only [mul_add, zero_add] using hs.add ho

/-- Two measurements may differ at small scales and in their two parts.
Agreement of the large-scale totals fixes the finite calibrated mass. -/
theorem conserved_mass {S₀ S₁ O₀ O₁ : ℝ → ℝ} {M₀ M₁ C : ℝ}
    (hc : 0 < C)
    (hs₀ : Tendsto (fun s => s*S₀ s) atTop (𝓝 0))
    (hs₁ : Tendsto (fun s => s*S₁ s) atTop (𝓝 0))
    (ho₀ : Tendsto (fun s => s*O₀ s) atTop (𝓝 (C*M₀)))
    (ho₁ : Tendsto (fun s => s*O₁ s) atTop (𝓝 (C*M₁)))
    (same : ∀ᶠ s in atTop, S₀ s + O₀ s = S₁ s + O₁ s) : M₀ = M₁ := by
  have eq : (fun s => s*(S₀ s + O₀ s)) =ᶠ[atTop] (fun s => s*(S₁ s + O₁ s)) := by
    filter_upwards [same] with s he
    exact congrArg (fun a => s*a) he
  exact mul_left_cancel₀ hc.ne' (tendsto_nhds_unique
    ((total_limit hs₀ ho₀).congr' eq) (total_limit hs₁ ho₁))

/-- The final step for unbounded mass. The threshold estimate itself is
an integral inequality in §15.1 and is supplied as an explicit premise. -/
theorem total_diverges {m R S O : ℝ → ℝ} {C : ℝ} (hc : 0 < C)
    (hm : Tendsto m atTop atTop) (hr : Tendsto R atTop atTop)
    (hs : ∀ᶠ s in atTop, 0 ≤ S s)
    (bound : ∀ᶠ s in atTop, C*m (R s) ≤ s*O s) :
    Tendsto (fun s => s*(S s + O s)) atTop atTop := by
  apply tendsto_atTop.2
  intro b
  filter_upwards [hs,bound,eventually_ge_atTop (0:ℝ),
    (hm.comp hr).eventually (eventually_ge_atTop (b/C))] with s h1 h2 h3 h4
  have h5 : b ≤ m (R s) * C := (div_le_iff₀ hc).mp h4
  nlinarith [mul_nonneg h3 h1]

/-- An explicit nonuniqueness family for the closed-space counting rule. -/
def extension (α peak variation : ℝ) := (1-α)*peak + α*variation

theorem all_standards (α M : ℝ) : extension α M M = M := by
  unfold extension
  ring

theorem sphere_separates {a G α β : ℝ} (ha : 0 < a) (hg : 0 < G) (h : α < β) :
    extension α (a/(2*G)) (a/G) < extension β (a/(2*G)) (a/G) := by
  unfold extension
  field_simp
  nlinarith [mul_lt_mul_of_pos_left h ha]

end Geometry

-- The compiler reports every axiom used via these transitive dependencies.
#print axioms conservation
#print axioms Probe.spectral_rigidity
#print axioms Kraus.three_response
#print axioms Kraus.conjugation_response
#print axioms Geometry.profile_diverges
#print axioms Probe.uniform_collision
#print axioms Probe.pure_collision
#print axioms Geometry.conserved_mass
#print axioms Geometry.total_diverges
#print axioms Geometry.sphere_separates

end SymmetryOrder
end

