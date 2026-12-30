import SymmetryOrder.Prediction.Risk
import Mathlib.Algebra.Star.SelfAdjoint
import Mathlib.Algebra.Star.StarRingHom
import Mathlib.Algebra.Star.Unitary

noncomputable section

namespace SymmetryOrder.Prediction

/-!
# From states and dynamics to trials

Real parts of normalized positive states suffice. Only additivity,
normalization and positivity on squares are needed by the proof.
Scores are self-adjoint. No assumption about traces, dimension,
time-translation symmetry or a Hamiltonian occurs in the transfer.
-/

structure State (A : Type*) [Ring A] [StarRing A] where
  ev : A →+ ℝ
  unit : ev 1 = 1
  positive : ∀ x, 0 ≤ ev (star x * x)

namespace State

variable {A B : Type*} [Ring A] [StarRing A] [Ring B] [StarRing B]
variable (p q : State A)

def label : selfAdjoint A →+ ℝ where
  toFun x := (p.ev x - q.ev x)/2
  map_zero' := by simp
  map_add' x y := by simp only [AddSubgroup.coe_add,map_add]; ring

theorem quadratic (x : selfAdjoint A) :
    0 ≤ p.ev ((x:A) * x) := by
  have hx : star (x:A) = x := x.property
  simpa only [hx] using p.positive x

theorem risk_eq (x : selfAdjoint A) :
    1 - (2 * label p q x - (p.ev ((x:A)*x) + q.ev ((x:A)*x))/2) =
    (p.ev ((1-(x:A))*(1-x)) + q.ev ((1+(x:A))*(1+x)))/2 := by
  change 1 - (2 * ((p.ev x - q.ev x)/2) - _) = _
  simp only [sub_mul,mul_sub,add_mul,mul_add,one_mul,mul_one,map_sub,map_add,p.unit,q.unit]
  ring

def trial : Trial (selfAdjoint A) where
  signal := label p q
  cost x := (p.ev ((x:A)*x) + q.ev ((x:A)*x))/2
  cross x y := (p.ev ((x:A)*y+(y:A)*x) + q.ev ((x:A)*y+(y:A)*x))/4
  zero := by simp
  sum x y := by
    simp only [AddSubgroup.coe_add,add_mul,mul_add,map_add]
    ring
  risk x := by
    have hx : star (x:A) = x := x.property
    have hh := p.positive (1-(x:A))
    have hk := q.positive (1+(x:A))
    rw [star_sub,star_one,hx] at hh
    rw [star_add,star_one,hx] at hk
    rw [← sub_nonneg,risk_eq]
    exact div_nonneg (add_nonneg hh hk) (by norm_num)

def along (e : B ≃⋆+* A) : State B where
  ev := p.ev.comp e.toRingEquiv.toRingHom.toAddMonoidHom
  unit := by change p.ev (e 1) = 1; rw [map_one,p.unit]
  positive x := by
    change 0 ≤ p.ev (e (star x * x))
    rw [map_mul,map_star]
    exact p.positive _

def score (e : B ≃⋆+* A) (x : selfAdjoint B) : selfAdjoint A :=
  ⟨e x,show star (e (x:B)) = e x by rw [← map_star,show star (x:B) = x from x.property]⟩

theorem step (e : B ≃⋆+* A) (r s : State B)
    (hp : ∀ x, p.ev (e x) = r.ev x) (hq : ∀ x, q.ev (e x) = s.ev x) :
    (trial r s).total ≤ (trial p q).total := by
  apply Trial.processing _ _ (score e)
  · intro b
    change (p.ev (e b) - q.ev (e b))/2 = (r.ev b - s.ev b)/2
    rw [hp,hq]
  · intro b
    change (p.ev (e b * e b) + q.ev (e b * e b))/2 ≤
      (r.ev ((b:B)*b) + s.ev ((b:B)*b))/2
    rw [← map_mul,hp,hq]

theorem transport (e : B ≃⋆+* A) (V : AddSubgroup (selfAdjoint A))
    (W : AddSubgroup (selfAdjoint B)) :
    let P := trial p q
    let Q := trial (p.along e) (q.along e)
    P.sym V + P.ord V = Q.sym W + Q.ord W := by
  dsimp only
  rw [Trial.decompose,Trial.decompose]
  refine le_antisymm (step _ _ e.symm _ _ ?_ ?_)
    (step p q e _ _ (fun _ => rfl) (fun _ => rfl))
  · intro x
    change p.ev (e (e.symm x)) = p.ev x
    rw [e.apply_symm_apply]
  · intro x
    change q.ev (e (e.symm x)) = q.ev x
    rw [e.apply_symm_apply]

/-- The Heisenberg pullback for any unitary, even an endpoint of a
time-dependent evolution. -/
def conjugate (u : unitary A) : A ≃⋆+* A where
  toFun x := star (u:A) * x * u
  invFun x := (u:A) * x * star (u:A)
  left_inv x := by
    dsimp only
    rw [← mul_assoc,← mul_assoc,unitary.mul_star_self_of_mem u.property,one_mul,
      mul_assoc,unitary.mul_star_self_of_mem u.property,mul_one]
  right_inv x := by
    dsimp only
    rw [← mul_assoc,← mul_assoc,unitary.star_mul_self_of_mem u.property,one_mul,
      mul_assoc,unitary.star_mul_self_of_mem u.property,mul_one]
  map_add' x y := by simp only [mul_add,add_mul]
  map_mul' x y := by
    simp only [mul_assoc]
    rw [← mul_assoc (u:A) (star (u:A)),unitary.mul_star_self_of_mem u.property,one_mul]
  map_star' x := by simp only [star_mul,star_star,mul_assoc]

theorem quantum (u : unitary A) (V W : AddSubgroup (selfAdjoint A)) :
    let P := trial p q
    let Q := trial (p.along (conjugate u)) (q.along (conjugate u))
    P.sym V + P.ord V = Q.sym W + Q.ord W :=
  transport p q (conjugate u) V W

end State

end SymmetryOrder.Prediction
