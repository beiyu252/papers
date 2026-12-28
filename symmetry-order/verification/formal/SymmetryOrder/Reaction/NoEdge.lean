import SymmetryOrder.Reaction.Exhaust
import SymmetryOrder.Reaction.CloudLaw

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Tail

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust Cloud Rate

/-!
# A local mass receiver in matter

The sign of the anisotropy is derived for the profile family.
A vacuum assumption would be incorrect at every finite radius.
-/

def weigh (G R : ℝ) (d : Packet) :=
  R^3*(d.trace/3+√((5/9)*d.spread))/(2*G)

def site (j : Jet) (T : Meter) (r : Tri) (p : ball r) : Sample :=
  ⟨j.spatial,j.speeds,T,r,p⟩

theorem shell {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E) (v : 0 < P.I)
    (j : Jet) (ordered : j.cross ≤ j.round)
    {R : ℝ} (hr : 0 < R) (l : j.l = 1/R^2)
    (G : ℝ) (T : Meter) (r : Tri) (p : ball r) :
    weigh G R (transmit P (site j T r p)) = Jet.mass G R (R*j.u) (R*j.b) := by
  obtain ⟨m,a,_⟩ := extract P v (site j T r p)
  rw [weigh,m,a,j.form hr l]
  change R^3*(trace3 (gauss j.spatial j.speeds)/3 +
    √((5/9)*spread (gauss j.spatial j.speeds)))/(2*G) = _
  rw [j.signals.1,j.signals.2,j.actual_values.1,
    show 5/9*(4/5*(j.round-j.cross)^2) = ((2/3)*(j.round-j.cross))^2 by ring,
    sqrt_sq (mul_nonneg (by norm_num) (sub_nonneg.mpr ordered))]
  ring

namespace Profile

variable (P : Profile) {G c t x u z : ℝ} (h : 0 < time c t) (p : 0 < x)

def probe (s x : ℝ) := axis (2*P.source s x) (P.source s x)

def assay (q : u^2+z^2 ≤ 1) (G c t x : ℝ) :=
  site ((P.model c).J t x) (P.probe (time c t) x) (spin G u z t) (legal q G t)

include h p

theorem difference :
    let s := time c t
    let j := (P.model c).J t x
    j.round-j.cross = (3/2)*j.round*(1-P.factor s x) := by
  obtain ⟨_,a,b,_⟩ := P.sectional c t x
  dsimp only
  rw [a,b,P.relative h p]
  ring

theorem ordered : ((P.model c).J t x).cross ≤ ((P.model c).J t x).round := by
  rw [← sub_nonneg,P.difference h p,(P.sectional c t x).2.1]
  exact mul_nonneg (by positivity) (sub_nonneg.mpr (P.between h p).2.le)

theorem read (q : u^2+z^2 ≤ 1) (a : u ≠ 0) :
    weigh G ((P.model c).R t x)
      (transmit (Cloud.trial q G t) (P.assay q G c t x)) = P.mass c G x := by
  have w : 0 < (Cloud.trial q G t).I := by
    have v : Cloud.reference q G t x 0 1 0 = (Cloud.trial q G t).I := sum _ _ _ _ _
    rw [← v,Cloud.conserved]
    positivity
  exact (shell _ w _ (P.ordered h p) (P.positive h p).1 rfl _ _ _ _).trans (P.enclosed h p G)

theorem signals (q : u^2+z^2 ≤ 1) (e : c = Cloud.factor z) (G : ℝ) :
    let S := P.assay q G c t x
    let s := time c t
    let D := P.factor s x
    let B := (c*U s x)^2
    S.trace = 3*B*D ∧ S.shearCost = (9/5)*B^2*(1-D)^2 ∧
    S.stress = 3*B*D ∧ S.moment = P.source s x ^ 2 * (5+4*z) := by
  let j := (P.model c).J t x
  have a : trace3 (gauss j.spatial j.speeds) = c^2*P.source (time c t) x := by
    rw [j.signals.1]
    unfold j
    rw [P.tensor h p]
    rfl
  have b := ((P.model c).J t x).signals.2
  rw [P.difference h p,(P.sectional c t x).2.1] at b
  have w : c^2 = 2+z := e ▸ (bound q).2
  dsimp only
  refine ⟨a.trans ?_,b.trans ?_,?_,?_⟩
  · unfold source
    ring
  · ring
  · simp only [assay,site,Sample.stress,probe,spin,spin_mean,source,mul_pow,w]
    ring
  simp only [assay,site,Sample.moment,probe,spin,Meter.split,spin_mean,spin_noise]
  ring

end Profile
end SymmetryOrder.Reaction.Tail
