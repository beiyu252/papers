import SymmetryOrder.Rate.Secant

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# The two-rod inverse remains Lipschitz when the optimal axis changes
-/

namespace Stability

theorem box {v p : ℝ} (h : band v p) :
    0 ≤ p ∧ v^2 ≤ 1/10000 ∧ p^2 ≤ 9/40000 := by
  obtain ⟨a,b,c,d⟩ := h
  exact ⟨by linarith,by nlinarith,by nlinarith⟩

theorem crossing {v p u q : ℝ} (h : band v p) (k : band u q)
    (a : v ≤ p) (b : q ≤ u) :
    ∃ t ∈ Icc (0:ℝ) 1, ∃ m, band m m ∧
      m^2 = (1-t)*v^2+t*u^2 ∧ m^2 = (1-t)*p^2+t*q^2 := by
  let f (t : ℝ) := ((1-t)*v^2+t*u^2) - ((1-t)*p^2+t*q^2)
  have c : ContinuousOn f (Icc 0 1) := by unfold f; fun_prop
  obtain ⟨t,ht,e⟩ := intermediate_value_Icc zero_le_one c (show (0:ℝ) ∈ Icc (f 0) (f 1) by
    simp only [f,sub_zero,sub_self,one_mul,zero_mul,add_zero,zero_add]
    exact ⟨sub_nonpos.mpr (pow_le_pow_left₀ h.1 a 2),
      sub_nonneg.mpr (pow_le_pow_left₀ (box k).1 b 2)⟩)
  have ht' := sub_nonneg.mpr ht.2
  have t0 := ht.1
  let m := √((1-t)*v^2+t*u^2)
  have s : m^2 = (1-t)*v^2+t*u^2 := Real.sq_sqrt (by positivity)
  have l := mul_le_mul_of_nonneg_left (box h).2.1 ht'
  have r := mul_le_mul_of_nonneg_left (box k).2.1 t0
  have pos : 0 ≤ m := Real.sqrt_nonneg _
  have hi : m ≤ 1/100 := by nlinarith only [l,r,s,pos]
  exact ⟨t,ht,m,⟨pos,hi,by linarith,by linarith⟩,s,s.trans (sub_eq_zero.mp e)⟩

theorem piece {v p u q t m : ℝ} (ht : 0 ≤ t)
    (a : m^2 = (1-t)*v^2+t*u^2) (b : m^2 = (1-t)*p^2+t*q^2) :
    error v p m m = t*error v p u q := by
  have reduce (a b : ℝ) (he : m^2 = (1-t)*a^2+t*b^2) :
      |a^2-m^2| = t * |a^2-b^2| := by
    rw [he,show a^2-((1-t)*a^2+t*b^2) = t*(a^2-b^2) by ring,
      abs_mul,abs_of_nonneg ht]
  rw [error,error,reduce v u a,reduce p q b,mul_max_of_nonneg _ _ ht]

theorem mixed {v p u q : ℝ} (h : band v p) (k : band u q) (a : v ≤ p) (b : q ≤ u) :
    |inferred v p - inferred u q| ≤ 41/18*error v p u q := by
  obtain ⟨t,ht,m,l,r,s⟩ := crossing h k a b
  have f := slope h l a le_rfl
  have g := other b (le_refl m)
  rw [piece ht.1 r s] at f
  have e : error u q m m = (1-t)*error u q v p :=
    piece (sub_nonneg.mpr ht.2) (by linarith) (by linarith)
  rw [e,show error u q v p = error v p u q by
    unfold error; rw [abs_sub_comm (u^2),abs_sub_comm (q^2)]] at g
  have z := abs_sub_le (inferred v p) (inferred m m) (inferred u q)
  rw [abs_sub_comm (inferred m m)] at z
  linarith

theorem stable {v p u q : ℝ} (h : band v p) (k : band u q) :
    |inferred v p - inferred u q| ≤ 41/18*error v p u q := by
  rcases le_total v p with a|a <;> rcases le_total u q with b|b
  · exact slope h k a b
  · exact mixed h k a b
  · rw [abs_sub_comm,show error v p u q = error u q v p by
      unfold error; rw [abs_sub_comm (v^2),abs_sub_comm (p^2)]]
    exact mixed k h b a
  · exact other a b

end Stability

end SymmetryOrder.Rate.Shape.Sharp
