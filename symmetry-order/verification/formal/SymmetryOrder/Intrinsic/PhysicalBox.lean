import SymmetryOrder.Intrinsic.Twins

noncomputable section

open Set Real

namespace SymmetryOrder.Intrinsic.Star.Box

open Spherical Tidal Body

/-!
# Realizing a two-channel uncertainty box with regular stars

Every point in the range 0 < 2P ≤ D can be probed strictly outside
a regular star with dominant matter. The two reported scalars are
the signed section P and the independently reconstructible D = 1/r².
-/

def predict (G P D : ℝ) := ((√D)⁻¹)^3*P/(2*G)

def test (B : Body) (r : ℝ) (P D : ℝ) :=
  let j := B.outsideJet r 0
  B.R < r ∧ j.round = P ∧ inverseArea j.round j.dT j.dX = D

theorem price (G : ℝ) {B : Body} {r P D : ℝ} (h : test B r P D) :
    B.mass G = predict G P D := by
  obtain ⟨u,rfl,rfl⟩ := h
  exact (Twins.measured B u.le 0 G).symm

variable {P D r : ℝ}

theorem inverse (q : 0 < D) : 0 < (√D)⁻¹ ∧ 1/((√D)⁻¹)^2 = D := by
  exact ⟨by positivity,by rw [inv_pow,sq_sqrt q.le,one_div,inv_inv]⟩

theorem build (h : 0 < P) (s : 0 < r) (k : 2*P ≤ 1/r^2) :
    ∃ B, test B r P (1/r^2) := by
  have m : 27*P/8*(2*r/3)^2 ≤ 3/4 := by
    have a := (le_div_iff₀ (by positivity : 0 < r^2)).mp k
    linarith
  let B : Body := ⟨27*P/8,2*r/3,by positivity,by positivity,m⟩
  have w : B.R < r := by change 2*r/3 < r; linarith
  have v : (B.outsideJet r 0).round = P := by
    rw [(B.outside_curvature w.le 0).1,tide]
    change 2*(27*P/8*(2*r/3)^3/2/r^3) = _
    field_simp
    norm_num
  refine ⟨B,w,v,?_⟩
  have n : (B.outsideJet r 0).round ≠ 0 := by rw [v]; exact h.ne'
  exact recovers (vacuum _ (B.exterior w.le 0).1) n

theorem realizes (h : 0 < P) (k : 2*P ≤ D) : ∃ B r, test B r P D := by
  obtain ⟨p,e⟩ := inverse (by linarith : 0 < D)
  obtain ⟨B,b⟩ := build h p (k.trans_eq e.symm)
  rw [e] at b
  exact ⟨B,_,b⟩

theorem order {G p d : ℝ} (g : 0 < G) (a : 0 < P) (c : P ≤ p)
    (l : 0 < d) (e : d ≤ D) : predict G P D ≤ predict G p d := by
  have i : (√D)⁻¹ ≤ (√d)⁻¹ := by
    simpa only [one_div] using one_div_le_one_div_of_le (sqrt_pos.2 l) (sqrt_le_sqrt e)
  unfold predict
  exact div_le_div_of_nonneg_right (mul_le_mul
    (pow_le_pow_left₀ (by positivity) i 3) c a.le (by positivity)) (by positivity)

end SymmetryOrder.Intrinsic.Star.Box
