import SymmetryOrder.Rate.Reconstruct
import SymmetryOrder.Gravity.ObservedCycle

noncomputable section

open Real

namespace SymmetryOrder.Rate

open Radial Radial.ProperRound

/-!
# The very two events used against a size-only reconstruction

Only a single even score is required at each equator. The early
contrast is obtained by adding the two optimized reference scores.
-/

variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D}
    {G z : ℝ} {a : ℝ → ℝ} {t : ℝ}

def massRead (G r i s : ℝ) := r*i/(2*G*s)
def wholeRead (G r i s : ℝ) := r*i/(G*s)

theorem one_score (L : Link P Q U) (hp : 0 < reference Q z) (G r v : ℝ) :
    massRead G r (reference Q z) (U.even v) = r*(1+v^2)/(2*G) := by
  have h := (L.decode hp v).2.2
  rw [squared] at h
  rw [massRead,show 1+v^2=reference Q z/U.even v by linarith]
  rw [div_eq_mul_inv,div_eq_mul_inv,div_eq_mul_inv,mul_inv_rev]
  ring

theorem calibrated_equator (L : Link P Q U) (hp : 0 < reference Q z)
    (hg : 0 < G) (ha : 0 < a t) {F : ℝ → ℝ → ℝ} (hf : Standard G (a t) F) :
    let v := deriv a t
    let m := massRead G (a t) (reference Q z) (U.even v)
    let e := wholeRead G (a t) (reference Q z) (U.even v)
    m = F v v ∧ m = (metric a).mass G t (π/2) ∧
    e = variation ((metric a).mass G t) ∧
    e = a t*(1+v^2)/G ∧ 0 < e := by
  dsimp only
  have he : wholeRead G (a t) (reference Q z) (U.even (deriv a t)) =
      2*massRead G (a t) (reference Q z) (U.even (deriv a t)) := by
    unfold wholeRead massRead
    have hs := (L.decode hp (deriv a t)).1
    field_simp
  rw [he,one_score L hp,hf.unique,ProperRound.total hg ha,equator ha]
  unfold peak
  refine ⟨by ring,rfl,rfl,?_,by positivity⟩
  field_simp

theorem static_round {W : ℝ → Experiment D} (L : ∀ t, Link P Q (W t)) (hp : 0 < reference Q z)
    (hg : 0 < G) (ha : ∀ t, 0 < a t) (h : ∀ t u, a t = a u) (r t : ℝ) :
    wholeRead G (a r) (reference Q z) ((W r).even (deriv a r)) =
      wholeRead G (a t) (reference Q z) ((W t).even (deriv a t)) := by
  have he : a = fun _ => a r := funext fun u => h u r
  have hz (x : ℝ) : deriv a x = 0 := by rw [he,deriv_const]
  have hx (x : ℝ) := (calibrated_equator (L x) hp hg (ha x) (standard G (a x))).2.2.2.1
  rw [hx,hx,hz,hz,h r t]

open ScalarCycle

theorem resolve (L : Link P Q U) (hp : 0 < reference Q z) (hg : 0 < G) :
    let x := deriv ScalarCycle.a 0
    let y := deriv ScalarCycle.a π
    let i := reference Q z
    Q.even x = 1024*i/1025 ∧ U.even y = 1024*i/1033 ∧
    Q.even x + Q.odd x = U.even y + U.odd y ∧ U.even y < Q.even x ∧
    massRead G 1 i (Q.even x) = top G 0 ∧ massRead G 1 i (U.even y) = top G π ∧
    wholeRead G 1 i (U.even y) - wholeRead G 1 i (Q.even x) = 1/(128*G) := by
  obtain ⟨_,_,e,f,_⟩ := events
  have k : Q.I = reference Q z := (Q.panel _).symm
  have m := (L.transport z).symm
  have r : Q.even (deriv ScalarCycle.a 0) = 1024*reference Q z/1025 := by
    rw [deriv_a,e,(Q.readings _).1,k]
    ring
  have t : U.even (deriv ScalarCycle.a π) = 1024*reference Q z/1033 := by
    rw [deriv_a,f,(U.readings _).1,m]
    ring
  dsimp only
  refine ⟨r,t,L.across _ _,?_,?_,?_,?_⟩
  · rw [r,t]
    linarith
  · rw [massRead,r,(gap hg).1]
    field_simp
    norm_num
  · rw [massRead,t,(gap hg).2.1]
    field_simp
    norm_num
  · rw [wholeRead,wholeRead,t,r]
    field_simp
    norm_num

end SymmetryOrder.Rate
