import SymmetryOrder.Reaction.NoEdge

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Tail

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust Cloud

/-!
# Two-sided estimates for the raw structural load

The constants do not depend on the profile, the label or the
observation time. Both the curvature and the apparatus fluctuate.
-/

theorem envelope {B d w : ℝ} (d0 : 0 ≤ d) (d1 : d ≤ 1)
    (low : (3*B*d)^2 ≤ w) (high : w ≤ (4/3)*(3*B*d)^2) :
    let D := (3*B*d)^2+(9/5)*B^2*(1-d)^2+w
    (18/11)*B^2 ≤ D ∧ D ≤ 21*B^2 := by
  constructor
  · linarith only [low,sq_nonneg (B*(11*d-1))]
  have t : 0 ≤ B^2*(1-d)*(96+114*d) :=
    mul_nonneg (mul_nonneg (sq_nonneg _) (sub_nonneg.mpr d1)) (by positivity)
  linarith only [high,t]

namespace Profile

variable (P : Profile) {G c t x u z : ℝ} (h : 0 < time c t) (p : 0 < x)
    (q : u^2+z^2 ≤ 1) (e : c = Cloud.factor z)

def load (q : u^2+z^2 ≤ 1) (G c t x : ℝ) := (P.assay q G c t x).price 0 1 0

include h p e

theorem price_bounds (G : ℝ) :
    let B := (c*U (time c t) x)^2
    (18/11)*B^2 ≤ P.load q G c t x ∧ P.load q G c t x ≤ 21*B^2 := by
  let s := time c t
  let B := (c*U s x)^2
  let D := P.factor s x
  let S := P.assay q G c t x
  obtain ⟨a,b,d,k⟩ := P.signals h p q e G
  have l : (3*B*D)^2 ≤ S.moment := d ▸ S.variance.2
  have m : S.moment ≤ (4/3)*(3*B*D)^2 := by
    have r : 3*B*D = P.source s x * (2+z) := by
      unfold B D source
      rw [mul_pow,show c^2 = 2+z by rw [e,(bound q).2]]
      ring
    rw [r,k]
    unfold s
    linarith only [sq_nonneg (P.source (time c t) x*(2*z+1))]
  have y : P.load q G c t x = S.trace^2+S.shearCost+S.moment := by
    change S.price 0 1 0 = _
    simp [Sample.price,Sample.moment]
  dsimp only
  rw [y,a,b]
  exact envelope (P.between h p).1.le (P.between h p).2.le l m

theorem weighted (g : 0 < G) :
    let r := (P.model c).R t x
    let W := r^6*P.load q G c t x
    (72/11)*G^2*(P.mass c G x)^2 ≤ W ∧ W ≤ 84*G^2*(P.mass c G x)^2 := by
  let r := (P.model c).R t x
  let B := (c*U (time c t) x)^2
  have a : P.mass c G x = r^3*B/(2*G) := by
    rw [← P.enclosed h p G]
    have b := (P.sectional c t x).2.1
    exact (((P.model c).J t x).form (P.positive h p).1 rfl G).trans
      (by rw [b]; rfl)
  have n : 0 ≤ r^6 := by positivity
  have w : G^2*(P.mass c G x)^2 = r^6*B^2/4 := by
    rw [a]
    field_simp
    ring
  obtain ⟨l,v⟩ := P.price_bounds h p q e G
  change (72/11)*G^2*(P.mass c G x)^2 ≤ r^6*P.load q G c t x ∧
    r^6*P.load q G c t x ≤ 84*G^2*(P.mass c G x)^2
  change (18/11)*B^2 ≤ _ at l
  change _ ≤ 21*B^2 at v
  constructor <;> linarith only [w,mul_le_mul_of_nonneg_left l n,mul_le_mul_of_nonneg_left v n]

end Profile
end SymmetryOrder.Reaction.Tail
