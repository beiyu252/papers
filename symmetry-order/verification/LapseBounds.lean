import ClockMaterial

/-!
# Global lapse bounds from measured directional work

On the supercritical and critical side a common, explicitly
integrable comparison for all time slices prevents past entry from
spatial infinity. On the other side a lower growth bound produces an
incoming timelike history with a finite time interval.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Material
open Real Intrinsic Intrinsic.Spherical Directional.Berger Index

/-- Compare scalar records by independent pointwise slopes. -/
theorem compare {a b : ℝ} (h : a ≤ b) (f g : ℝ → ℝ)
    (init : f a ≤ g a)
    (k : ∀ x ∈ Icc a b, ∃ u v, HasDerivAt f u x ∧ HasDerivAt g v x ∧ u ≤ v) :
    f b ≤ g b := by
  have e : AntitoneOn (f-g) (Icc a b) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc a b)
    · intro x hx
      obtain ⟨_,_,d,r,_⟩ := k x hx
      exact (d.sub r).continuousAt.continuousWithinAt
    · intro x hx
      obtain ⟨_,_,d,r,_⟩ := k x (interior_subset hx)
      exact (d.sub r).differentiableAt.differentiableWithinAt
    · intro x hx
      obtain ⟨_,_,d,r,p⟩ := k x (interior_subset hx)
      rw [(d.sub r).deriv]
      exact sub_nonpos.mpr p
  exact sub_nonpos.mp ((e (left_mem_Icc.mpr h) (right_mem_Icc.mpr h) h).trans
    (sub_nonpos.mpr init))

theorem step {a b w : ℝ} (h : a ≤ b) (f : ℝ → ℝ)
    (k : ∀ x ∈ Icc a b, ∃ u, HasDerivAt f u x ∧ w ≤ u) :
    f a + (b-a)*w ≤ f b := by
  apply compare h (fun x => f a+(x-a)*w) _ (by simp)
  intro x hx
  obtain ⟨u,d,v⟩ := k x hx
  exact ⟨_,_,(((hasDerivAt_id' x).sub_const a).mul_const w).const_add _,d,by simpa using v⟩

theorem ceiling {a b w : ℝ} (h : a ≤ b) (f : ℝ → ℝ)
    (k : ∀ x ∈ Icc a b, ∃ u, HasDerivAt f u x ∧ u ≤ w) :
    f b ≤ f a + (b-a)*w := by
  apply compare h _ (fun x => f a+(x-a)*w) (by simp)
  intro x hx
  obtain ⟨u,d,v⟩ := k x hx
  exact ⟨_,_,d,(((hasDerivAt_id' x).sub_const a).mul_const w).const_add _,by simpa using v⟩

def scaled (q r : ℝ) := exp ((2-q)*log r)

theorem formula (q : ℝ) {r : ℝ} (h : 0 < r) :
    scaled q r = transverse q r * r^2 := by
  rw [scaled,transverse,show (2-q)*log r = -q*log r + 2*log r by ring,exp_add,two_mul,exp_add,exp_log h,pow_two]

namespace Profile
variable (D : Profile) {q x y : ℝ} (h : D.field q)

include h

theorem convex (hx : 0 ≤ x) : 0 < D.z x := by
  rw [h _ hx]
  exact mul_pos (positive _ _) (D.future _ hx)

theorem speeds (hx : 0 ≤ x) (hy : x ≤ y) : D.v x ≤ D.v y := by
  have a := step (w := 0) hy D.v (fun z t =>
    ⟨_,D.second z (hx.trans t.1),(D.convex h (hx.trans t.1)).le⟩)
  simpa using a

theorem out (hx : 0 ≤ x) : 0 ≤ D.v x :=
  D.outward.trans (D.speeds h le_rfl hx)

theorem increase (hx : 0 ≤ x) (hy : x ≤ y) : D.N x ≤ D.N y := by
  have a := step (w := 0) hy D.N (fun z t =>
    ⟨_,D.first z (hx.trans t.1),D.out h (hx.trans t.1)⟩)
  simpa using a

theorem one (hx : 0 ≤ x) : 1 ≤ D.N x :=
  D.value.ge.trans (D.increase h le_rfl hx)

theorem weak (h2 : 2 ≤ q) (hx : 0 ≤ x) : D.z x * D.N x ≤ 1 := by
  rw [h x hx,mul_assoc,← pow_two,← formula q (D.future _ hx),scaled]
  exact exp_le_one_iff.mpr
    (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h2) (log_nonneg (D.one h hx)))

theorem strong (h2 : q < 2) (hx : 0 ≤ x) : 1 ≤ D.z x * D.N x := by
  rw [h x hx,mul_assoc,← pow_two,← formula q (D.future _ hx),scaled]
  exact one_le_exp_iff.mpr
    (mul_nonneg (sub_nonneg.mpr h2.le) (log_nonneg (D.one h hx)))

end Profile

def factor (s : ℝ) := s^2+2*s+4
def ruler (x : ℝ) := (1+x)*(1+log (1+x))

theorem factor_gt {s : ℝ} (h : 0 ≤ s) : 2 < factor s := by
  unfold factor
  nlinarith

theorem ruler_pos {x : ℝ} (h : 0 ≤ x) : 0 < ruler x := by
  have a := log_nonneg (show 1 ≤ 1+x by linarith)
  unfold ruler
  positivity

namespace Profile
variable (D : Profile) {q x s : ℝ} (h : D.field q) (p : 2 ≤ q)

theorem last (h : D.field q) (hx : 0 ≤ x) : D.N x ≤ 1+x*D.v x := by
  have t := ceiling (w := D.v x) hx D.N
    (fun y hy => ⟨_,D.first y hy.1,D.speeds h hy.1 hy.2⟩)
  rwa [D.value,sub_zero] at t

include h p

theorem linear (hx : 0 ≤ x) : D.v x ≤ D.v 0+x := by
  simpa using ceiling (w := 1) hx D.v (fun y hy =>
    ⟨_,D.second y hy.1,(le_mul_of_one_le_right (D.convex h hy.1).le
      (D.one h hy.1)).trans (D.weak h p hy.1)⟩)

theorem logarithm (hx : 0 ≤ x) (b : D.v 0 ≤ s) :
    log (D.N x) ≤ s+2*log (1+x) := by
  have u := D.outward.trans b
  have y : D.N x ≤ exp s*((1+x)*(1+x)) := by
    apply (D.last h hx).trans
    apply le_trans (b := 1+x*(s+x))
    · gcongr
      linarith only [D.linear h p hx,b]
    apply le_trans _ (mul_le_mul_of_nonneg_right (add_one_le_exp s)
      (show 0 ≤ (1+x)*(1+x) by positivity))
    nlinarith [mul_nonneg u (sq_nonneg x)]
  have a := log_le_log (D.future x hx) y
  rw [log_mul (exp_pos s).ne' (by positivity),log_exp,
    log_mul (by positivity) (by positivity),← two_mul] at a
  exact a

theorem slow (hx : 0 ≤ x) :
    (D.v x)^2 ≤ (D.v 0)^2 + 2*log (D.N x) := by
  apply compare hx (fun y => D.v y^2) (fun y => D.v 0^2 + 2*log (D.N y))
    (by simp [D.value])
  intro y hy
  refine ⟨_,_,(D.second _ hy.1).pow 2,
    (((D.chart hy.1).1.const_mul 2).const_add _),?_⟩
  simp only [Nat.cast_ofNat,Nat.reduceSub,pow_one]
  have r : D.z y ≤ 1/D.N y := (le_div_iff₀ (D.future _ hy.1)).mpr (D.weak h p hy.1)
  calc
    _ ≤ 2*D.v y*(1/D.N y) := mul_le_mul_of_nonneg_left r
      (mul_nonneg (by norm_num) (D.out h hy.1))
    _ = _ := by ring

theorem moderate (hx : 0 ≤ x) (b : D.v 0 ≤ s) :
    D.N x ≤ factor s * ruler x := by
  have u := D.outward.trans b
  have a := factor_gt u
  have l := log_nonneg (show 1 ≤ 1+x by linarith)
  have d : D.v x ≤ factor s + 2*log (1+x) := by
    unfold factor
    nlinarith only [D.slow h p hx,D.logarithm h p hx b,D.outward,b,u,l,
      sq_nonneg (D.v x-1),pow_le_pow_left₀ D.outward b 2,sq_nonneg s]
  apply (D.last h hx).trans
  have g : factor s+2*log (1+x) ≤ factor s*(1+log (1+x)) := by
    nlinarith only [mul_nonneg (show 0 ≤ factor s-2 by linarith only [a]) l]
  rw [ruler]
  nlinarith only [mul_le_mul_of_nonneg_left (d.trans g) hx,a,l,
    mul_nonneg (show 0 ≤ factor s by linarith only [a]) l]

end Profile

def exponent (q : ℝ) := (2-q)/2
def cost (q : ℝ) := 5+(2-q)
def boost (q x : ℝ) := exp (exponent q * log (x/4))

theorem exponent_pos {q : ℝ} (h : q < 2) : 0 < exponent q :=
  half_pos (sub_pos.mpr h)

theorem cost_gt {q : ℝ} (h : q < 2) : 0 < cost q := by unfold cost;linarith

namespace Profile
variable (D : Profile) {q x : ℝ} (h : D.field q) (p : q < 2)
include h p

theorem attained : 1/2 ≤ D.v 1 := by
  rcases le_total (D.N 1) 2 with a|a
  · have b := step (w := 1/2) zero_le_one D.v (by
      intro y hy
      refine ⟨_,D.second y hy.1,?_⟩
      have j := (D.increase h hy.1 hy.2).trans a
      linarith only [D.strong h p hy.1,
        mul_le_mul_of_nonneg_left j (D.convex h hy.1).le])
    linarith only [b,D.outward]
  · linarith only [a,D.last h zero_le_one]

theorem at_least (hx : 1 ≤ x) : 1/2 ≤ D.v x :=
  (D.attained h p).trans (D.speeds h zero_le_one hx)

theorem baseline (hx : 1 ≤ x) : x/2 ≤ D.N x := by
  have b := step (w := 1/2) hx D.N (fun y hy =>
    ⟨_,D.first _ (zero_le_one.trans hy.1),D.at_least h p hy.1⟩)
  linarith only [b,D.one h zero_le_one]

theorem boot (hx : 0 ≤ x) :
    scaled q (D.N x) ≤ 1+exponent q * (D.v x)^2 := by
  apply compare hx (fun y => scaled q (D.N y)) (fun y => 1+exponent q*D.v y^2)
  · simp only [scaled,D.value,log_one,mul_zero,exp_zero]
    exact le_add_of_nonneg_right (mul_nonneg (exponent_pos p).le (sq_nonneg _))
  intro y hy
  refine ⟨_,_,((D.chart hy.1).1.const_mul (2-q)).exp,
    (((D.second y hy.1).pow 2).const_mul (exponent q)).const_add _,le_of_eq ?_⟩
  have a : exp ((2-q)*log (D.N y)) = D.z y * D.N y := by
    rw [h _ hy.1,mul_assoc,← pow_two]
    exact formula q (D.future _ hy.1)
  simp only [Nat.cast_ofNat,Nat.reduceSub,pow_one,a,exponent]
  have b := D.future y hy.1
  field_simp

theorem accelerating (hx : 1 ≤ x) :
    exp (exponent q * log (D.N x)) ≤ cost q * D.v x := by
  have a := D.at_least h p hx
  have b := D.out h (zero_le_one.trans hx)
  have y : exp (exponent q * log (D.N x))^2 = scaled q (D.N x) := by
    rw [pow_two,← exp_add,scaled,exponent]
    congr 1
    ring
  apply le_of_sq_le_sq _ (mul_nonneg (cost_gt p).le b)
  rw [y,mul_pow]
  apply (D.boot h p (zero_le_one.trans hx)).trans
  have e : exponent q+4 ≤ cost q ^2 := by
    unfold exponent cost
    nlinarith [sq_nonneg (2-q)]
  nlinarith only [mul_le_mul_of_nonneg_right e (sq_nonneg (D.v x)),
    pow_le_pow_left₀ (by norm_num) a 2]

theorem steep (hx : 2 ≤ x) :
    x/2 * boost q x ≤ D.N x * cost q := by
  have a : 1 ≤ x/2 := by linarith
  have b : x/2 ≤ x := by linarith
  have f : x/4 ≤ D.N (x/2) := by
    linarith only [D.baseline h p a]
  have k : boost q x ≤ cost q * D.v (x/2) := by
    apply le_trans _ (D.accelerating h p a)
    exact exp_le_exp.mpr (mul_le_mul_of_nonneg_left
      (log_le_log (by linarith only [hx]) f) (exponent_pos p).le)
  have d := step (w := D.v (x/2)) b D.N (fun y hy =>
    ⟨_,D.first _ ((zero_le_one.trans a).trans hy.1),D.speeds h (zero_le_one.trans a) hy.1⟩)
  have l : x/2 * D.v (x/2) ≤ D.N x := by
    linarith only [d,D.one h (zero_le_one.trans a)]
  linarith only [mul_le_mul_of_nonneg_left k (zero_le_one.trans a),
    mul_le_mul_of_nonneg_right l (cost_gt p).le]

end Profile

end Material
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Material.compare
#print axioms SymmetryOrder.Controller.Material.step
#print axioms SymmetryOrder.Controller.Material.ceiling
#print axioms SymmetryOrder.Controller.Material.formula
#print axioms SymmetryOrder.Controller.Material.Profile.convex
#print axioms SymmetryOrder.Controller.Material.Profile.speeds
#print axioms SymmetryOrder.Controller.Material.Profile.out
#print axioms SymmetryOrder.Controller.Material.Profile.increase
#print axioms SymmetryOrder.Controller.Material.Profile.one
#print axioms SymmetryOrder.Controller.Material.Profile.weak
#print axioms SymmetryOrder.Controller.Material.Profile.strong
#print axioms SymmetryOrder.Controller.Material.factor_gt
#print axioms SymmetryOrder.Controller.Material.ruler_pos
#print axioms SymmetryOrder.Controller.Material.Profile.last
#print axioms SymmetryOrder.Controller.Material.Profile.linear
#print axioms SymmetryOrder.Controller.Material.Profile.logarithm
#print axioms SymmetryOrder.Controller.Material.Profile.slow
#print axioms SymmetryOrder.Controller.Material.Profile.moderate
#print axioms SymmetryOrder.Controller.Material.exponent_pos
#print axioms SymmetryOrder.Controller.Material.cost_gt
#print axioms SymmetryOrder.Controller.Material.Profile.attained
#print axioms SymmetryOrder.Controller.Material.Profile.at_least
#print axioms SymmetryOrder.Controller.Material.Profile.baseline
#print axioms SymmetryOrder.Controller.Material.Profile.boot
#print axioms SymmetryOrder.Controller.Material.Profile.accelerating
#print axioms SymmetryOrder.Controller.Material.Profile.steep
