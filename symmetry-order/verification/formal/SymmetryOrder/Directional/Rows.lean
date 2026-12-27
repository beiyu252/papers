import SymmetryOrder.Directional.Locality
import Mathlib.Analysis.Normed.Group.Quotient

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# An operator equation with measured local couplings

A row is in the closed absolute convex hull, with specified radius,
of the next level at the same instant. No finite-volume cutoff or
finite-dimensional algebra is used. The reservoir term is explicit.
-/

variable {I X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y]

def Row (z : I → X) (w : ℝ) (v : X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ (m : ℕ) (j : Fin m → I) (c : Fin m → ℝ),
    (∑ k, |c k|) ≤ w ∧ ‖v - ∑ k, c k • z (j k)‖ ≤ ε

theorem exact_row {z : I → X} {w : ℝ} {m : ℕ} (j : Fin m → I) (c : Fin m → ℝ)
    (h : (∑ k, |c k|) ≤ w) : Row z w (∑ k, c k • z (j k)) := by
  intro ε he
  exact ⟨m,j,c,h,by rw [sub_self,norm_zero]; exact he.le⟩

theorem one_term {z : I → X} {w a : ℝ} (i : I) (h : |a| ≤ w) :
    Row z w (a • z i) := by
  simpa using exact_row (z := z) (w := w) (m := 1) (fun _ => i) (fun _ => a) (by simpa)

theorem test {z : I → X} {w M : ℝ} {v : X} (h : Row z w v)
    (T : X →L[ℝ] Y) (contract : ∀ x, ‖T x‖ ≤ ‖x‖)
    (hp : 0 ≤ M) (hb : ∀ i, ‖T (z i)‖ ≤ M) : ‖T v‖ ≤ w * M := by
  by_contra! hn
  let ε := (‖T v‖-w*M)/2
  obtain ⟨m,j,c,hc,he⟩ := h ε (by unfold ε; linarith)
  let a := ∑ k, c k • z (j k)
  have b : ‖T a‖ ≤ w * M := by
    unfold a
    rw [map_sum]
    refine (norm_sum_le _ _).trans ?_
    apply le_trans _ (mul_le_mul_of_nonneg_right hc hp)
    rw [Finset.sum_mul]
    apply Finset.sum_le_sum
    intro k _
    rw [map_smul,norm_smul,Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (hb _) (abs_nonneg _)
  have e := (contract (v-a)).trans he
  rw [map_sub] at e
  unfold ε at e
  linarith only [hn,b,e,norm_sub_norm_le (T v) (T a)]

structure Equation (J : Set ℝ) (w : ℕ → ℝ) (x port : ℕ → I → ℝ → X) : Prop where
  small : ∀ t ∈ J, ∀ n i, ‖x n i t‖ ≤ 1
  rule : ∀ t ∈ J, ∀ n i, ∃ v : X,
    HasDerivAt (x n i) (v + port n i t) t ∧ Row (fun j => x (n+1) j t) (w n) v

def NoInput (J : Set ℝ) (port : ℕ → I → ℝ → X) :=
  ∀ t ∈ J, ∀ n i, port n i t = 0

theorem segment {f : ℝ → Y} {s t M : ℝ} (h : s ≤ t)
    (h' : ∀ z ∈ Icc s t, ∃ y, HasDerivAt f y z ∧ ‖y‖ ≤ M) :
    ‖f t - f s‖ ≤ M*|t-s| := by
  rw [abs_of_nonneg (sub_nonneg.2 h)]
  apply norm_image_sub_le_of_norm_deriv_le_segment' (f' := deriv f) (b := t)
    _ _ t (right_mem_Icc.2 h)
  · intro z hz
    obtain ⟨y,hy,_⟩ := h' z hz
    rw [hy.deriv]
    exact hy.hasDerivWithinAt
  · intro z hz
    obtain ⟨y,hy,hb⟩ := h' z (Ico_subset_Icc_self hz)
    rwa [hy.deriv]

theorem difference {f : ℝ → Y} {s t M : ℝ}
    (h : ∀ z ∈ [[s,t]], ∃ y, HasDerivAt f y z ∧ ‖y‖ ≤ M) :
    |‖f t‖ - ‖f s‖| ≤ M*|t-s| := by
  apply (abs_norm_sub_norm_le _ _).trans
  rcases le_total s t with he | he
  · rw [uIcc_of_le he] at h
    exact segment he h
  · rw [uIcc_of_ge he] at h
    rw [norm_sub_rev,abs_sub_comm]
    exact segment he h

end SymmetryOrder.Directional.Response
