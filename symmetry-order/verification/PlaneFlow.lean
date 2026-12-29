import ClockRouting

/-!
# A positive-time flow on the plane

For a globally Lipschitz vector field the trajectory starting at
any point is defined for every nonnegative time. We include the proof
to avoid assuming global solvability of the constitutive equation.
A bounded truncation supplies the local Picard construction on any
requested interval. Gronwall shows that it never changes the drift
on the physical half of that interval.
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
namespace Plane
abbrev Point := ℝ × ℝ

def limit (b x : ℝ) := max (-b) (min b x)
def box (b : ℝ) (x : Point) : Point := (limit b x.1,limit b x.2)

theorem limited (b : ℝ) : LipschitzWith 1 (limit b) := by
  simpa [limit,id_eq] using
    (LipschitzWith.const (-b)).max ((LipschitzWith.const b).min
      (LipschitzWith.id (α := ℝ)))

theorem clipped (b : ℝ) : LipschitzWith 1 (box b) := by
  simpa only [one_mul,max_self] using ((limited b).comp LipschitzWith.prod_fst).prodMk
    ((limited b).comp LipschitzWith.prod_snd)

theorem bound {b : ℝ} (h : 0 ≤ b) (x : Point) : ‖box b x‖ ≤ b := by
  rw [Prod.norm_def]
  have a (y : ℝ) : ‖limit b y‖ ≤ b := by
    rw [norm_eq_abs,abs_le]
    exact ⟨le_max_left ..,max_le (by linarith) (min_le_left ..)⟩
  exact max_le (a _) (a _)

theorem same {b : ℝ} {x : Point} (h : ‖x‖ ≤ b) : box b x = x := by
  have a (y : ℝ) (hy : ‖y‖ ≤ b) : limit b y = y := by
    rw [norm_eq_abs,abs_le] at hy
    rw [limit,min_eq_right hy.2,max_eq_right hy.1]
  rw [Prod.norm_def,max_le_iff] at h
  exact Prod.ext (a _ h.1) (a _ h.2)

theorem smaller {b : ℝ} (h : 0 ≤ b) (x : Point) : ‖box b x‖ ≤ ‖x‖ := by
  have a := (clipped b).dist_le_mul x 0
  rwa [same (x := 0) (by simpa using h),dist_zero_right,dist_zero_right,NNReal.coe_one,one_mul] at a

theorem localPath {g : Point → Point} {K L : ℝ≥0}
    (h : LipschitzWith K g) (u : ∀ x, ‖g x‖ ≤ L) (z : Point) {b : ℝ} (p : 0 ≤ b) :
    ∃ f : ℝ → Point, f 0 = z ∧ ∀ t ∈ Icc 0 b, HasDerivAt f (g (f t)) t := by
  let a : ℝ≥0 := ⟨L * (b+1),by positivity⟩
  let t : Icc (-1:ℝ) (b+1) := ⟨0,by constructor <;> linarith⟩
  have v : IsPicardLindelof (fun _ => g) t z a 0 L K := by
    apply IsPicardLindelof.of_time_independent (fun x _ => u x) h.lipschitzOnWith
    change (L:ℝ) * max (b+1-0) (0- -1) ≤ (L:ℝ)*(b+1)-(↑(0:ℝ≥0):ℝ)
    simp [max_eq_left (show 1 ≤ b+1 by linarith)]
  obtain ⟨f,w,d⟩ := v.exists_eq_forall_mem_Icc_hasDerivWithinAt₀
  refine ⟨f,w,fun x hx => ?_⟩
  have l : -1 < x := by linarith [hx.1]
  have k : x < b+1 := by linarith [hx.2]
  exact (d _ ⟨l.le,k.le⟩).hasDerivAt (Icc_mem_nhds l k)

variable {g : Point → Point} {K : ℝ≥0} (h : LipschitzWith K g)
include h

theorem growth (x : Point) : ‖g x‖ ≤ K*‖x‖+‖g 0‖ := by
  have e := h.dist_le_mul x 0
  rw [dist_zero_right] at e
  simpa using (dist_triangle (g x) (g 0) 0).trans (add_le_add e (le_refl _))

theorem existsPath (z : Point) {b : ℝ} (p : 0 ≤ b) :
    ∃ f : ℝ → Point, f 0 = z ∧ ∀ t ∈ Icc 0 b, HasDerivAt f (g (f t)) t := by
  have c : Continuous (fun t => (K:ℝ)*gronwallBound ‖z‖ K ‖g 0‖ t + ‖g 0‖) :=
    (continuous_const.mul
      (continuous_iff_continuousAt.mpr fun t => (hasDerivAt_gronwallBound _ _ _ t).continuousAt)
      ).add continuous_const
  obtain ⟨B,H⟩ := (isCompact_Icc (a := 0) (b := b)).bddAbove_image c.continuousOn
  let L : ℝ≥0 := ⟨max 0 B,le_max_left ..⟩
  have a : LipschitzWith K (box L ∘ g) := by simpa only [one_mul] using (clipped L).comp h
  obtain ⟨f,w,d⟩ := localPath (L := L) a (fun _ => bound L.property _) z p
  refine ⟨f,w,fun t ht => ?_⟩
  have e := norm_le_gronwallBound_of_norm_deriv_right_le (f' := fun x => box L (g (f x)))
    (δ := ‖z‖) (K := K) (ε := ‖g 0‖)
    (show ContinuousOn f (Icc 0 b) from
      fun x hx => (d _ hx).continuousAt.continuousWithinAt)
    (fun x hx => (d _ (Ico_subset_Icc_self hx)).hasDerivWithinAt) (by rw [w])
    (fun x _ => (smaller L.property _).trans (growth h (f x))) t ht
  rw [sub_zero] at e
  have j : ‖g (f t)‖ ≤ L := by
    apply (growth h _).trans
    apply (add_le_add (mul_le_mul_of_nonneg_left e K.property) le_rfl).trans
    exact le_trans (H (mem_image_of_mem _ ht)) (le_max_right _ B)
  have r := d _ ht
  rw [Function.comp_apply,same j] at r
  exact r

theorem stability {f w : ℝ → Point} {b : ℝ} (p : 0 ≤ b)
    (f1 : ∀ x ∈ Icc 0 b, HasDerivAt f (g (f x)) x)
    (f2 : ∀ x ∈ Icc 0 b, HasDerivAt w (g (w x)) x) :
    dist (f b) (w b) ≤ dist (f 0) (w 0) * exp (K*b) := by
  have t := dist_le_of_trajectories_ODE (v := fun _ => g) (fun _ => h)
    (show ContinuousOn f (Icc 0 b) from
      fun x hx => (f1 x hx).continuousAt.continuousWithinAt)
    (fun _ hx => (f1 _ (Ico_subset_Icc_self hx)).hasDerivWithinAt)
    (show ContinuousOn w (Icc 0 b) from
      fun x hx => (f2 x hx).continuousAt.continuousWithinAt)
    (fun _ hx => (f2 _ (Ico_subset_Icc_self hx)).hasDerivWithinAt)
    le_rfl b ⟨p,le_rfl⟩
  rwa [sub_zero] at t

theorem globalPath (z : Point) :
    ∃ f : ℝ → Point, f 0 = z ∧ ∀ t, 0 ≤ t → HasDerivAt f (g (f t)) t := by
  have a : ∀ y : ℝ, ∃ f : ℝ → Point, f 0 = z ∧
      ∀ t ∈ Icc 0 (|y|+1), HasDerivAt f (g (f t)) t :=
    fun y => existsPath h z (by positivity)
  choose u e d using a
  have common (y v t : ℝ) (l : 0 ≤ t) (b : t ≤ |y|+1) (c : t ≤ |v|+1) :
      u y t = u v t := by
    have j := stability h l (f := u y) (w := u v)
      (fun x hx => d y x ⟨hx.1,hx.2.trans b⟩) (fun x hx => d v x ⟨hx.1,hx.2.trans c⟩)
    rw [e,e,dist_self,zero_mul] at j
    exact dist_le_zero.mp j
  let f := fun x => u (max 0 x) x
  refine ⟨f,e _,fun x hx => ?_⟩
  have k : x < |x|+1 := (le_abs_self x).trans_lt (by linarith)
  have r : f =ᶠ[𝓝 x] u x := by
    rcases hx.eq_or_lt with y|y
    · subst x
      filter_upwards [gt_mem_nhds k] with t ht
      rcases le_total t 0 with a|a
      · simp only [f,max_eq_left a]
      exact common _ _ t a (by linarith [le_max_right (0:ℝ) t,le_abs_self (max 0 t)]) ht.le
    · filter_upwards [lt_mem_nhds y,gt_mem_nhds k] with t ht v
      exact common _ _ t ht.le (by linarith [le_max_right (0:ℝ) t,le_abs_self (max 0 t)]) v.le
  have j := d x x ⟨hx,k.le⟩
  rw [← r.eq_of_nhds] at j
  exact j.congr_of_eventuallyEq r

end Plane
end Material
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Material.Plane.limited
#print axioms SymmetryOrder.Controller.Material.Plane.clipped
#print axioms SymmetryOrder.Controller.Material.Plane.bound
#print axioms SymmetryOrder.Controller.Material.Plane.same
#print axioms SymmetryOrder.Controller.Material.Plane.smaller
#print axioms SymmetryOrder.Controller.Material.Plane.localPath
#print axioms SymmetryOrder.Controller.Material.Plane.growth
#print axioms SymmetryOrder.Controller.Material.Plane.existsPath
#print axioms SymmetryOrder.Controller.Material.Plane.stability
#print axioms SymmetryOrder.Controller.Material.Plane.globalPath
