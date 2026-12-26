import SymmetryOrder.Rate.Stretch

noncomputable section

open scoped ENNReal

namespace SymmetryOrder.Rate.Stretch

open Directions

/-!
# Two finite visits or one exceptional squared speed

On each sweep, convergence at two distinct squared speeds implies
convergence at every speed. An unbounded reference radius rules out
two such visits for the classical homologous response.
-/

variable {ι W : Type*} [LinearOrder ι] {S : Set ι}

theorem unbounded (f : ι → ℝ) (h : ∀ M : ℝ, ∃ i ∈ S, M < f i) :
    total f S = ∞ := by
  obtain ⟨i,hi,_⟩ := h 0
  by_contra hn
  obtain ⟨j,hj,hj'⟩ := h (f i + (total f S).toReal)
  have he : edist (f j) (f i) ≤ total f S := eVariationOn.edist_le f hj hi
  rw [edist_dist,Real.dist_eq] at he
  have hu := ENNReal.toReal_mono hn he
  rw [ENNReal.toReal_ofReal (abs_nonneg _)] at hu
  linarith [le_abs_self (f j-f i)]

theorem unbounded_cube (R : ι → ℝ) {G : ℝ} (hg : 0 < G)
    (h : ∀ M : ℝ, ∃ i ∈ S, M < R i) :
    total (fun i => R i^3/(2*G)) S = ∞ := by
  apply unbounded
  intro M
  obtain ⟨i,hi,hm⟩ := h (max 1 (M*(2*G)))
  have hx : 1 < R i := (le_max_left _ _).trans_lt hm
  refine ⟨i,hi,(lt_div_iff₀ (by positivity : 0 < 2*G)).mpr ?_⟩
  have hh : 0 < (R i-1)*(R i+1)*R i :=
    mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
  linarith [(le_max_right _ _).trans_lt hm]

theorem add_finite {f g : ι → ℝ} (hf : total f S < ∞) (hg : total g S < ∞) (c : ℝ) :
    total (fun i => f i + c*g i) S < ∞ := by
  apply (triangle f (fun i => c*g i) S).trans_lt
  rw [multiply]
  exact ENNReal.add_lt_top.mpr ⟨hf,ENNReal.mul_lt_top ENNReal.ofReal_lt_top hg⟩

theorem difference {A B : W → ι → ℝ} {w : W} {p q : ℝ} (hne : p ≠ q)
    (hp : total (affine A B p w) S < ∞) (hq : total (affine A B q w) S < ∞) :
    total (B w) S < ∞ := by
  have h := add_finite hp hq (-1)
  have e : (fun i => affine A B p w i + -1 * affine A B q w i) = fun i => (p-q)*B w i := by
    funext i
    simp only [affine]
    ring
  rw [e,multiply] at h
  by_contra! hn
  have he := top_unique hn
  rw [he,ENNReal.mul_top (ENNReal.ofReal_pos.mpr (abs_pos.mpr (sub_ne_zero.mpr hne))).ne'] at h
  exact lt_irrefl _ h

theorem finite_iff (A B : W → ι → ℝ) (w : W) {p q : ℝ} (hne : p ≠ q) :
    (total (affine A B p w) S < ∞ ∧ total (affine A B q w) S < ∞) ↔
    total (A w) S < ∞ ∧ total (B w) S < ∞ := by
  constructor
  · rintro ⟨hp,hq⟩
    have hb := difference hne hp hq
    have h := add_finite hp hb (-p)
    have e : (fun i => affine A B p w i + -p*B w i) = A w := by
      funext i
      simp [affine]
    exact ⟨e ▸ h,hb⟩
  rintro ⟨ha,hb⟩
  exact ⟨add_finite ha hb p,add_finite ha hb q⟩

theorem exceptional {A B : W → ι → ℝ} {w : W} {p q : ℝ}
    (hs : total (B w) S = ∞) (hp : total (affine A B p w) S < ∞)
    (hq : total (affine A B q w) S < ∞) : p = q := by
  by_contra hn
  exact (difference hn hp hq).ne hs

end SymmetryOrder.Rate.Stretch
