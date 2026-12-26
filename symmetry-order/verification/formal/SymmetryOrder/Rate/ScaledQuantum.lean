import SymmetryOrder.Rate.QuantumHistory
import SymmetryOrder.Rate.Stretch
import SymmetryOrder.Rate.Observables

noncomputable section

open scoped ENNReal

namespace SymmetryOrder.Rate.Stretch

open Directions Prediction

/-!
# The radius-first experiment under the same change of scale

The filter becomes √a times the original one. The isotropic
dimensionless strain is v times the reference radius operator.
No commutation with the filter is assumed.
-/

structure Quantum (D : Type*) [Ring D] [StarRing D] where
  filter : D
  k : selfAdjoint D
  space : QShape.Tensor D

namespace Quantum

variable {D : Type*} [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    (s : Quantum D) (p : State D) (G a v : ℝ)

def R : selfAdjoint D := ⟨star s.filter*s.filter,IsSelfAdjoint.star_mul_self _⟩

def patch : QShape.Patch D :=
  ⟨Real.sqrt a • s.filter,s.k,(v • s.R,0,0),s.space⟩

def rest := p.ev (star s.filter*((s.k:D)-QShape.quad s.space)*s.filter)/(2*G)
def inertia := p.ev (star ((s.R:D)*s.filter)*((s.R:D)*s.filter))/(2*G)

omit [Algebra ℝ D] [StarModule ℝ D] in
theorem nonnegative (hg : 0 < G) : 0 ≤ s.inertia p G :=
  div_nonneg (p.positive _) (by positivity)

theorem scale_filter (ha : 0 < a) :
    weight p (s.patch a v).filter = a*weight p s.filter := by
  simp only [weight,patch,star_smul,star_trivial,smul_mul_assoc,mul_smul_comm,
    smul_smul,Real.mul_self_sqrt ha.le,scale_square]

omit [Algebra ℝ D] [StarModule ℝ D] in
theorem quad_self (x : QShape.Tensor D) : star (QShape.quad x) = QShape.quad x := by
  simp only [QShape.quad,star_sub,star_mul,show star (x.1:D) = x.1 from x.1.property,
    show star (x.2.1:D) = x.2.1 from x.2.1.property,
    show star (x.2.2:D) = x.2.2 from x.2.2.property]

theorem shape (ha : 0 < a) :
    QShape.ordered p G (s.patch a v) = a*(s.rest p G + v^2*s.inertia p G) := by
  let U := (s.k:D)-QShape.quad s.space
  let V := (s.R:D)*s.filter
  have eq : (s.k:D)+QShape.quad (s.patch a v).time-QShape.quad s.space =
      U + (v^2) • ((s.R:D)*s.R) := by
    simp only [patch,QShape.quad,selfAdjoint.val_smul,AddSubgroup.coe_zero,
      zero_mul,sub_zero,smul_mul_assoc,mul_smul_comm,smul_smul,sq,U]
    abel
  have hU : star (star s.filter * U * s.filter) = star s.filter * U * s.filter := by
    simp only [U,star_mul,star_star,star_sub,quad_self,
      show star (s.k:D) = s.k from s.k.property,mul_assoc]
  have e₁ : star s.filter*((s.R:D)*s.R)*s.filter = star V*V := by
    simp only [V,star_mul,show star (s.R:D) = s.R from s.R.property,mul_assoc]
  have e₂ : star (s.patch a v).filter*((s.k:D)+QShape.quad (s.patch a v).time-
      QShape.quad s.space)*(s.patch a v).filter = a • (star s.filter*U*s.filter) +
      (a*v^2) • (star V*V) := by
    rw [eq,← e₁]
    change star (Real.sqrt a • s.filter)*(U+v^2 • ((s.R:D)*s.R))*
      (Real.sqrt a • s.filter) = _
    rw [star_smul,star_trivial,smul_mul_assoc,smul_mul_assoc,mul_smul_comm,smul_smul,
      Real.mul_self_sqrt ha.le]
    rw [mul_add,mul_smul_comm,add_mul,smul_mul_assoc,smul_add,smul_smul]
  unfold QShape.ordered
  change p.ev (star (s.patch a v).filter*((s.k:D)+QShape.quad (s.patch a v).time-
      QShape.quad s.space)*(s.patch a v).filter)/(2*G) = _
  rw [e₂,map_add,scale_sa p hU,scale_square]
  simp only [rest,inertia,U,V]
  ring

variable {H E J : Type*} [AddCommGroup H] [AddCommGroup E] [AddCommGroup J]
    [Module ℝ H] [Module ℝ E] [Module ℝ J] {P : Experiment H} {Q : Experiment E}
    {U : Experiment J} {z l : ℝ}

theorem read (ha : 0 < a) (hb : 0 < weight p s.filter) (L : Link P Q U)
    (hp : 0 < reference Q z) (hl : l ≠ 0) :
    QShape.decoder G (reference Q z) l (QShape.data p (s.patch a v) U l) =
      a*(s.rest p G + v^2*s.inertia p G) := by
  have hw : 0 < weight p (s.patch a v).filter := by
    rw [s.scale_filter p a v ha]
    exact mul_pos ha hb
  obtain ⟨h,k⟩ := QShape.reconstruction p L hp hl (s.patch a v) hw (tests G _)
  exact h.trans (k.trans (s.shape p G a v ha))

end Quantum

end SymmetryOrder.Rate.Stretch
