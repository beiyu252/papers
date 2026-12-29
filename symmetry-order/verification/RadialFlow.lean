import PlaneFlow

/-!
# Existence, uniqueness and stability for all material exponents q ≥ 0

No optical or energy condition is needed to solve the radial equation.
The choice of central normal clock is a normalization. Its radial
gradient is free continuous time-dependent boundary data.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Material
open Real Intrinsic Intrinsic.Spherical Directional.Berger Index

open scoped NNReal
namespace Radial

def acceleration (q r : ℝ) := transverse q r * r

theorem derivative (q : ℝ) {r : ℝ} (h : 0 < r) :
    HasDerivAt (acceleration q) ((1-q)*transverse q r) r := by
  convert ((((hasDerivAt_id' r).log h.ne').const_mul (-q)).exp).mul (hasDerivAt_id' r) using 1
  unfold transverse
  field_simp
  ring

theorem finite {q : ℝ} (p : 0 ≤ q) :
    LipschitzOnWith ‖1-q‖₊ (acceleration q) (Ici 1) := by
  apply (convex_Ici (1:ℝ)).lipschitzOnWith_of_nnnorm_hasDerivWithin_le
    (fun _ h => (derivative q (zero_lt_one.trans_le h)).hasDerivWithinAt)
  intro r h
  apply NNReal.coe_le_coe.mp
  change ‖(1-q)*transverse q r‖ ≤ ‖1-q‖
  rw [norm_mul,Real.norm_of_nonneg (positive _ _).le]
  exact mul_le_of_le_one_right (norm_nonneg _) (dominant p h)

def clamp (r : ℝ) := max 1 r

theorem clip : LipschitzWith 1 clamp := by
  simpa [clamp,id_eq] using
    (LipschitzWith.const (1:ℝ)).max (LipschitzWith.id (α := ℝ))

def F (q : ℝ) (w : Plane.Point) := (w.2,acceleration q (clamp w.1))
def rate (q : ℝ) := max 1 ‖1-q‖₊

theorem lipschitz {q : ℝ} (p : 0 ≤ q) : LipschitzWith (rate q) (F q) := by
  have t : LipschitzWith ‖1-q‖₊ (acceleration q ∘ clamp) := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    have e := clip.dist_le_mul x y
    rw [NNReal.coe_one,one_mul] at e
    exact ((finite p).dist_le_mul (clamp x) (mem_Ici.mpr (le_max_left 1 x))
      (clamp y) (mem_Ici.mpr (le_max_left 1 y))).trans
      (mul_le_mul_of_nonneg_left e (by positivity))
  simpa only [mul_one,rate,Function.comp_def,F] using
    (LipschitzWith.prod_snd (α := ℝ)).prodMk (t.comp LipschitzWith.prod_fst)

theorem positive (q r : ℝ) : 0 < acceleration q (clamp r) :=
  mul_pos (Material.positive _ _) (zero_lt_one.trans_le (le_max_left ..))

theorem solve {q s : ℝ} (p : 0 ≤ q) (a : 0 ≤ s) :
    ∃ D : Profile, D.field q ∧ D.v 0 = s := by
  obtain ⟨f,b,j⟩ := Plane.globalPath (lipschitz p) (1,s)
  let N := fun x => (f x).1
  let v := fun x => (f x).2
  let z := fun x => acceleration q (clamp (N x))
  have m : N 0 = 1 := congrArg Prod.fst b
  have n : v 0 = s := congrArg Prod.snd b
  have d : ∀ x, 0 ≤ x → HasDerivAt N (v x) x :=
    fun x h => (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt x (j x h)
  have k : ∀ x, 0 ≤ x → HasDerivAt v (z x) x :=
    fun x h => (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt x (j x h)
  have l : ∀ x, 0 ≤ x → 0 ≤ v x := by
    intro x h
    have y := step (w := 0) h v (fun r hr =>
      ⟨_,k _ hr.1,(positive q (N r)).le⟩)
    simpa only [mul_zero,add_zero] using le_trans
      (show 0 ≤ v 0 + (x-0)*0 by simpa [n] using a) y
  have u : ∀ x, 0 ≤ x → 1 ≤ N x := by
    intro x h
    simpa only [m,mul_zero,add_zero] using step (w := 0) h N (fun r hr =>
      ⟨_,d _ hr.1,l _ hr.1⟩)
  refine ⟨⟨N,v,z,fun x h => zero_lt_one.trans_le (u x h),m,l 0 le_rfl,d,k⟩,?_,n⟩
  intro x h
  change acceleration q (max 1 (N x)) = _
  rw [max_eq_right (u x h)]
  rfl

end Radial

namespace Profile
def state (D : Profile) (x : ℝ) := (D.N x,D.v x)

theorem equation {D : Profile} {q x : ℝ} (m : D.field q) (a : 0 ≤ x) :
    HasDerivAt D.state (Radial.F q (D.state x)) x := by
  have b : Radial.F q (D.state x) = (D.v x,D.z x) := by
    simp only [Radial.F,state,Radial.clamp,max_eq_right (D.one m a),Radial.acceleration,m x a]
  rw [b]
  exact (D.first x a).prodMk (D.second x a)

theorem comparison {D E : Profile} {q x : ℝ} (p : 0 ≤ q)
    (m : D.field q) (n : E.field q) (hx : 0 ≤ x) :
    dist (D.state x) (E.state x) ≤ dist (D.v 0) (E.v 0)*exp (Radial.rate q*x) := by
  have h := Plane.stability (Radial.lipschitz p) hx
    (fun _ a => equation m a.1) (fun _ a => equation n a.1)
  have w : dist (D.state 0) (E.state 0) = dist (D.v 0) (E.v 0) := by
    rw [state,state,D.value,E.value,dist_prod_same_left]
  rwa [w] at h

theorem unique {D E : Profile} {q : ℝ} (p : 0 ≤ q)
    (m : D.field q) (n : E.field q) (h : D.v 0 = E.v 0) :
    EqOn D.state E.state (Ici 0) := by
  intro x hx
  have a := comparison p m n hx
  rw [h,dist_self,zero_mul] at a
  exact dist_le_zero.mp a

end Profile

namespace Timeline

theorem exists_all {q : ℝ} (p : 0 ≤ q) {s : ℝ → ℝ} (h : Continuous s) (v : ∀ t, 0 ≤ s t) :
    ∃ R : Timeline, R.fields q ∧ (∀ t, (R.slice t).v 0 = s t) ∧
      (R.capture ↔ 2 ≤ q) := by
  choose D u b using fun t => Radial.solve p (v t)
  have c : Continuous (fun t => (D t).v 0) := (funext b).symm ▸ h
  let R : Timeline := ⟨D,c⟩
  exact ⟨R,u,b,R.threshold u⟩

theorem continuous_clock (R : Timeline) {q x : ℝ} (p : 0 ≤ q) (u : R.fields q) (hx : 0 ≤ x) :
    Continuous (fun t => ((R.slice t).N x,(R.slice t).v x)) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  rw [ContinuousAt,tendsto_iff_dist_tendsto_zero]
  have a := (R.center.continuousAt (x := t)).tendsto.dist (tendsto_const_nhds
    (x := (R.slice t).v 0))
  rw [dist_self] at a
  exact squeeze_zero (fun _ => dist_nonneg)
    (fun y => Profile.comparison p (u y) (u t) hx)
    (by simpa only [zero_mul] using a.mul_const (exp (Radial.rate q*x)))

end Timeline

/-- For a negative exponent the same field equation cannot extend
along an entire spatial half-line with the stated central data. -/
theorem admissible {D : Profile} {q : ℝ} (f : D.field q) : 0 ≤ q := by
  by_contra! k
  have q2 : q < 2 := by linarith
  have a : 1 < exponent q := by unfold exponent;linarith
  have b := cost_gt q2
  let w := (exponent q - 1)/cost q
  have u : 0 < w := div_pos (sub_pos.mpr a) b
  let E := fun x => exp ((1-exponent q)*log (D.N x))
  have v : ∀ x, 0 < E x := fun _ => exp_pos _
  have p : 1 ≤ 1 + E 1 / w := le_add_of_nonneg_right (div_pos (v 1) u).le
  have r := ceiling (w := -w) p E (by
    intro x hx
    have h := zero_le_one.trans hx.1
    have e := ((D.chart h).1.const_mul (1-exponent q)).exp
    refine ⟨_,e,?_⟩
    have y : exp ((1-exponent q)*log (D.N x)) =
        D.N x / exp (exponent q*log (D.N x)) := by
      rw [sub_mul,one_mul,exp_sub,exp_log (D.future x h)]
    rw [y]
    have j := D.future x h
    have t := D.accelerating f q2 hx.1
    unfold w
    field_simp
    nlinarith only [mul_nonneg (sub_pos.mpr a).le (sub_nonneg.mpr t)])
  rw [add_sub_cancel_left,mul_neg,div_mul_cancel₀ _ u.ne',add_neg_cancel] at r
  exact (v _).not_ge r

theorem domain {q : ℝ} :
    (∃ R : Timeline, R.fields q) ↔ 0 ≤ q := by
  constructor
  · rintro ⟨R,h⟩
    exact admissible (h 0)
  · intro h
    obtain ⟨R,f,_⟩ := Timeline.exists_all h (continuous_const (y := (0:ℝ))) (fun _ => le_rfl)
    exact ⟨R,f⟩

theorem average {f : ℝ → ℝ} (h : Continuous f) {a b : ℝ} (p : a ≤ b) :
    ∃ t ∈ Icc a b, (∫ x in a..b, f x) = f t * (b-a) := by
  rcases p.eq_or_lt with e|d
  · subst b
    exact ⟨a,⟨le_rfl,le_rfl⟩,by simp⟩
  have v (x : ℝ) := intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable a x)
    h.stronglyMeasurable.stronglyMeasurableAtFilter h.continuousAt
  obtain ⟨t,r,u⟩ := exists_hasDerivAt_eq_slope (fun y => ∫ x in a..y, f x) f d
    (fun x _ => (v x).continuousAt.continuousWithinAt) (fun x _ => v x)
  rw [intervalIntegral.integral_same,sub_zero] at u
  exact ⟨t,Ioo_subset_Icc_self r,((eq_div_iff (sub_pos.mpr d).ne').mp u).symm⟩

theorem integrated (R : Timeline) {q x : ℝ} (h : R.fields q) (hx : 0 ≤ x)
    (T : Ticks) (i : ℕ) :
    ∃ t ∈ Icc (T.stamp i) (T.stamp (i+1)),
      (∫ y in T.stamp i..T.stamp (i+1), (R.slice y).N x) = (R.slice t).N x * T.step i :=
  average (R.continuous_clock (admissible (h 0)) h hx).fst (T.mono (Nat.le_succ i))

theorem changing {q : ℝ} (p : 0 ≤ q) :
    ∃ R : Timeline, R.fields q ∧ (R.capture ↔ 2 ≤ q) ∧
      ∃ x > 0, (R.slice 0).N x ≠ (R.slice 1).N x := by
  obtain ⟨R,f,h,e⟩ := Timeline.exists_all p (continuous_id'.pow 2) (fun _ => sq_nonneg _)
  refine ⟨R,f,e,?_⟩
  by_contra! u
  have a : EqOn (R.slice 0).N (R.slice 1).N (Ici 0) := by
    intro x hx
    rcases (show 0 ≤ x from hx).eq_or_lt with r|r
    · rw [← r,Profile.value,Profile.value]
    · exact u x r
  have t := uniqueDiffWithinAt_Ici 0
  have y := ((R.slice 0).first 0 le_rfl).hasDerivWithinAt.derivWithin t
  have z := (((R.slice 1).first 0 le_rfl).hasDerivWithinAt.congr
    a (a (mem_Ici.mpr le_rfl))).derivWithin t
  have b := y.symm.trans z
  rw [h,h] at b
  norm_num at b

theorem invariant {R : Timeline} {q t s : ℝ} (h : R.fields q)
    (a : (R.slice t).v 0 = (R.slice s).v 0) :
    EqOn (R.slice t).state (R.slice s).state (Ici 0) :=
  Profile.unique (admissible (h t)) (h t) (h s) a

end Material
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Material.Radial.derivative
#print axioms SymmetryOrder.Controller.Material.Radial.finite
#print axioms SymmetryOrder.Controller.Material.Radial.clip
#print axioms SymmetryOrder.Controller.Material.Radial.lipschitz
#print axioms SymmetryOrder.Controller.Material.Radial.positive
#print axioms SymmetryOrder.Controller.Material.Radial.solve
#print axioms SymmetryOrder.Controller.Material.Profile.equation
#print axioms SymmetryOrder.Controller.Material.Profile.comparison
#print axioms SymmetryOrder.Controller.Material.Profile.unique
#print axioms SymmetryOrder.Controller.Material.Timeline.exists_all
#print axioms SymmetryOrder.Controller.Material.Timeline.continuous_clock
#print axioms SymmetryOrder.Controller.Material.admissible
#print axioms SymmetryOrder.Controller.Material.domain
#print axioms SymmetryOrder.Controller.Material.average
#print axioms SymmetryOrder.Controller.Material.integrated
#print axioms SymmetryOrder.Controller.Material.changing
#print axioms SymmetryOrder.Controller.Material.invariant
