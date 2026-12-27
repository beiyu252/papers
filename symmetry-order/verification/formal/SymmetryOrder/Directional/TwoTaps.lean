import SymmetryOrder.Directional.TwoMaps

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes.Two

/-!
# No pair of fixed linear taps is sufficient

Both admissible amplitudes give the same value even before each
additional tap is squared. The full common offset curve is dealt
with in the two-level realization.
-/

def mirror (a : Three) : Three := ![a 0,-a 1,-a 2]

def part (a : Three) := 20/3*a 0^2-4*(a 1^2+a 2^2)

def tensor (a b : Three) (r : ℝ) :=
  onPlane (mirror a+r • a) + outside ((-part a/weight b) • b+r • b)

theorem constant {a b : Three} {L : Tests}
    (ha : L (onPlane a) = 0) (hb : L (outside b) = 0) (r : ℝ) :
    L (tensor a b r) = L (onPlane (mirror a)) := by
  simp only [tensor,map_add,map_smul,ha,hb,smul_zero,add_zero]

theorem even (a b : Three) (hb : b ≠ 0) :
    square (read (tensor a b 1)) = square (read (tensor a b (-1))) := by
  let c := -part a/weight b
  have e : c*weight b = -part a := div_mul_cancel₀ _ (strictly hb).ne'
  have f (r : ℝ) : weight (c • b+r • b) = (c+r)^2 * weight b := by
    simp only [weight,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring
  unfold tensor
  rw [(diagonal _ _).1,(diagonal _ _).1,f,f]
  simp [mirror,part] at e ⊢
  linear_combination 4/15*e

theorem gap (a b : Three) (ha : a ≠ 0) :
    marked (tensor a b (-1)) < marked (tensor a b 1) := by
  unfold tensor
  rw [(diagonal _ _).2,(diagonal _ _).2]
  have h := strictly ha
  unfold weight at h
  simp [mirror]
  nlinarith only [h,sq_nonneg (a 0),sq_nonneg (a 1),sq_nonneg (a 2)]

theorem fewer (L : Tests) :
    ∃ K H : Six ℝ, square (read K) = square (read H) ∧
      L (read K) = L (read H) ∧ marked H < marked K := by
  let J := L.comp channels
  obtain ⟨a,ha,h⟩ := kernel (J.comp onPlane)
  obtain ⟨b,hb,k⟩ := kernel (J.comp outside)
  have e := constant (L := J) (a := a) (b := b) h k
  exact ⟨_,_,even a b hb,(e 1).trans (e (-1)).symm,gap a b ha⟩

end SymmetryOrder.Directional.Axes.Two
