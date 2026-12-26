import SymmetryOrder.Rate.Envelope

noncomputable section

open scoped ENNReal

namespace SymmetryOrder.Rate.Stretch

open Directions

/-!
# Response to a homogeneous change of scale

The principal variable is q, squared proper speed. No subtraction of
extended values occurs. Taking an infimum over sweeps preserves the
scaling and variation bounds but need not preserve convexity.
-/

variable {ι W : Type*} [LinearOrder ι]

theorem multiply (f : ι → ℝ) (c : ℝ) (S : Set ι) :
    total (fun i => c*f i) S = ENNReal.ofReal |c| * total f S := by
  have h (x y : ℝ) : edist (c*x) (c*y) = ENNReal.ofReal |c| * edist x y := by
    rw [edist_dist,edist_dist,Real.dist_eq,Real.dist_eq,← mul_sub,abs_mul,
      ENNReal.ofReal_mul (abs_nonneg _)]
  simp only [total,eVariationOn,h,ENNReal.mul_iSup,Finset.mul_sum]

def affine (A B : W → ι → ℝ) (q : ℝ) (w : W) (i : ι) := A w i + q * B w i
def reduced (A B : W → ι → ℝ) (S : Set ι) (q : ℝ) := low (affine A B q) S

variable (A B : W → ι → ℝ) (S : Set ι)

theorem split (m : W → ι → ℝ) {a : ℝ} (ha : 0 < a) (v : ℝ)
    (h : ∀ w i, m w i = a*(A w i+v^2*B w i)) :
    (∀ w, total (m w) S = ENNReal.ofReal a * total (affine A B (v^2) w) S) ∧
    low m S = ENNReal.ofReal a * reduced A B S (v^2) := by
  have e (w : W) : m w = fun i => a * affine A B (v^2) w i := funext (h w)
  have k (w : W) : total (m w) S =
      ENNReal.ofReal a * total (affine A B (v^2) w) S := by
    rw [e w,multiply,abs_of_pos ha]
  refine ⟨k,?_⟩
  unfold reduced low
  rw [ENNReal.mul_iInf_of_ne (ENNReal.ofReal_pos.mpr ha).ne' ENNReal.ofReal_ne_top]
  exact iInf_congr k

theorem convex (w : W) (p q t : ℝ) (ht : 0 ≤ t) (hu : t ≤ 1) :
    total (affine A B ((1-t)*p+t*q) w) S ≤
      ENNReal.ofReal (1-t) * total (affine A B p w) S +
      ENNReal.ofReal t * total (affine A B q w) S := by
  have h := triangle (fun i => (1-t)*affine A B p w i) (fun i => t*affine A B q w i) S
  have e : (fun i => (1-t)*affine A B p w i+t*affine A B q w i) =
      affine A B ((1-t)*p+t*q) w := by
    funext i
    simp only [affine]
    ring
  rw [e,multiply,multiply,abs_of_nonneg (sub_nonneg.mpr hu),abs_of_nonneg ht] at h
  exact h

theorem sensitivity (p q : ℝ) :
    let δ := ENNReal.ofReal |p-q| * ⨆ w, total (B w) S
    reduced A B S p ≤ reduced A B S q + δ ∧
    reduced A B S q ≤ reduced A B S p + δ := by
  have e := perturb (affine A B p) (affine A B q)
    (fun w i => (p-q)*B w i) S (by intro w i; simp only [affine]; ring)
  simpa only [multiply,reduced,ENNReal.mul_iSup] using e

theorem same_rate (m n : W → ι → ℝ) {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (v u : ℝ) (eq : v^2 = u^2)
    (h : ∀ w i, m w i = a*(A w i+v^2*B w i))
    (k : ∀ w i, n w i = b*(A w i+u^2*B w i)) :
    ENNReal.ofReal b * low m S = ENNReal.ofReal a * low n S := by
  rw [(split A B S m ha v h).2,(split A B S n hb u k).2,eq,mul_left_comm]

end SymmetryOrder.Rate.Stretch
