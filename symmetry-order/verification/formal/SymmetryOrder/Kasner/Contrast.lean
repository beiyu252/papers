import SymmetryOrder.Kasner.ScaleLaw
import SymmetryOrder.Kasner.Snapshots

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner

/-!
# Unbounded ratios at one and the same unit geometry

The constants A(1), B(1) come from the fixed graph, independently of
the vacuum history. Their exact values are not needed for the bound.
-/

open Leaf (A B)

def ref : Sector := ⟨2, by norm_num⟩

def common (G : ℝ) := (√π)^3/G * (A 1 + B 1)

theorem shared {G : ℝ} (hg : 0 < G) : 0 < common G :=
  mul_pos (by positivity) (add_pos_of_nonneg_of_pos (Leaf.ann one_pos.le) (Leaf.bp one_pos))

theorem at_one (P : Powers) (G : ℝ) :
    P.energy G 1 = (√π)^3/G * ((-P.q)*(P.p*A 1 + (P.r-P.p)*B 1)) := by
  have e := P.formula G one_pos
  rwa [Powers.tilt,one_rpow,one_rpow,mul_one,Powers.factor,change,mul_assoc] at e

theorem coefficient (u : Sector) (G : ℝ) :
    (powers u).energy G 1 = (√π)^3/G *
      ((u:ℝ)*((u:ℝ)+1)/den u^2 * (A 1 + ((u:ℝ)-1)*B 1)) := by
  rw [at_one]
  simp only [powers,family]
  ring

theorem reference (G : ℝ) : (powers ref).energy G 1 = 6/49 * common G := by
  rw [coefficient,common]
  norm_num [ref,den]
  ring

theorem shrink (u : Sector) {G : ℝ} (hg : 0 < G) :
    (u:ℝ) * (powers u).energy G 1 < common G := by
  have hu : 1 < (u:ℝ) := u.property
  have h : 0 < (u:ℝ) := one_pos.trans hu
  have a := Leaf.ann one_pos.le
  have b := Leaf.bp one_pos
  have hp : A 1 + ((u:ℝ)-1)*B 1 < (u:ℝ)*(A 1 + B 1) := by
    linarith only [b,mul_nonneg (sub_nonneg.mpr hu.le) a]
  have hd : (u:ℝ)^3*((u:ℝ)+1) < den u^2 := by
    unfold den
    nlinarith only [show 0 < (u:ℝ)^3+3*(u:ℝ)^2+2*(u:ℝ)+1 by positivity]
  have h₁ : 0 < den u := den_pos u
  rw [coefficient,common,mul_left_comm (u:ℝ)]
  apply mul_lt_mul_of_pos_left _ (by positivity)
  field_simp
  have hp' := mul_lt_mul_of_pos_left hp (show 0 < (u:ℝ)^2*((u:ℝ)+1) by positivity)
  have hd' := mul_lt_mul_of_pos_right hd (add_pos_of_nonneg_of_pos a b)
  linarith only [hp',hd']

theorem gap (u : Sector) {G : ℝ} (hg : 0 < G) :
    6*(u:ℝ)/49 * (powers u).energy G 1 < (powers ref).energy G 1 := by
  rw [reference]
  linarith only [shrink u hg]

theorem unbounded {G : ℝ} (hg : 0 < G) (M : ℝ) :
    ∃ u : Sector, M * (powers u).energy G 1 < (powers ref).energy G 1 := by
  obtain ⟨a,ha⟩ := exists_gt (max 1 (49*M/6))
  let u : Sector := ⟨a,lt_of_le_of_lt (le_max_left _ _) ha⟩
  refine ⟨u,lt_trans ?_ (gap u hg)⟩
  exact mul_lt_mul_of_pos_right (by
    change M < 6*a/49
    linarith only [(lt_of_le_of_lt (le_max_right _ _) ha)])
    ((powers u).positive_energy hg one_pos)

end SymmetryOrder.Kasner
