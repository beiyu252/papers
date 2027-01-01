import Unified.VisibleModes

/-!
One real-linear generator realizes the entire family. On each full turn, mode i is multiplied by the integer i+2. Successive differences reduce the return equations to a Vandermonde system.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
variable {n : ℕ}

def rate (i : Fin n) := Real.log ((i.val : ℝ)+2) / (2*Real.pi)

def march (t : ℝ) (x : Coord n) : Coord n :=
  ((Real.cos t*x.1.1 - Real.sin t*x.1.2, Real.sin t*x.1.1 + Real.cos t*x.1.2),
    fun i => Real.exp (rate i*t) * x.2 i)

def velocity (n : ℕ) : End ℝ (Coord n) where
  toFun x := ((-x.1.2,x.1.1),fun i => rate i*x.2 i)
  map_add' x y := by
    refine Prod.ext (Prod.ext (by simp [add_comm]) rfl) ?_
    funext i
    simp [mul_add]
  map_smul' r x := by
    refine Prod.ext (Prod.ext (by simp) rfl) ?_
    funext i
    simp [mul_left_comm]

def marchMap (t : ℝ) (n : ℕ) : End ℝ (Coord n) where
  toFun := march t
  map_add' x y := by
    refine Prod.ext (Prod.ext ?_ ?_) (funext fun i => ?_)
    all_goals simp [march]; ring
  map_smul' r x := by
    refine Prod.ext (Prod.ext ?_ ?_) (funext fun i => ?_)
    all_goals simp [march]; ring

theorem march_ode (x : Coord n) (t : ℝ) :
    HasDerivAt (fun s => march s x) (velocity n (march t x)) t := by
  let c := Real.hasDerivAt_cos t
  let s := Real.hasDerivAt_sin t
  have h := ((c.mul_const x.1.1).sub (s.mul_const x.1.2)).prodMk
    ((s.mul_const x.1.1).add (c.mul_const x.1.2))
  have k : HasDerivAt (fun a => fun i => Real.exp (rate i*a) * x.2 i)
      (fun i => rate i*(Real.exp (rate i*t)*x.2 i)) t := by
    refine hasDerivAt_pi.mpr fun i => ?_
    convert ((((hasDerivAt_id' t).const_mul (rate i)).exp).mul_const (x.2 i)) using 1
    ring
  convert h.prodMk k using 1
  refine Prod.ext (Prod.ext ?_ ?_) rfl
  all_goals simp [march,velocity]; ring

theorem march_analytic {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {p : V}
    {f : V → ℝ} {g : V → Coord n} (a : AnalyticAt ℝ f p) (b : AnalyticAt ℝ g p) :
    AnalyticAt ℝ (fun z => march (f z) (g z)) p := by
  have s := Real.analyticAt_sin.comp a
  have c := Real.analyticAt_cos.comp a
  exact (((c.fun_mul (first (first b))).fun_sub (s.fun_mul (second (first b)))).prod
    ((s.fun_mul (first (first b))).fun_add (c.fun_mul (second (first b))))).prod
      (AnalyticAt.pi fun i => (((analyticAt_const (v := rate i)).fun_mul a).rexp).fun_mul
        (at_index (second b) i))

end

section
variable {n : ℕ} {D : Coord n →ₗ[ℝ] Outputs I} {C : Outputs I}

def follow (D : Coord n →ₗ[ℝ] Outputs I) (C : Outputs I) (x : Coord n) (t : ℝ) :=
  C + D (march t x)

def statePath (D : Coord n →ₗ[ℝ] Outputs I) (C : Outputs I) (x : Coord n) (t : ℝ) :=
  point (follow D C x t)

omit [Nonempty I] in
theorem follow_analytic {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {p : V}
    {f : V → ℝ} {g : V → Coord n} (a : AnalyticAt ℝ f p) (b : AnalyticAt ℝ g p) :
    AnalyticAt ℝ (fun z => follow D C (g z) (f z)) p :=
  analyticAt_const.fun_add ((D.toContinuousLinearMap.analyticAt _).comp (march_analytic a b))

theorem realize (D : Coord n →ₗ[ℝ] Outputs I) (C : Outputs I) (j : Function.Injective D) :
    ∃ L : End ℝ (Mat I), ∀ x, Follows L (statePath D C x) := by
  let B := (outputMap I).comp D
  obtain ⟨G,e⟩ := LinearMap.exists_leftInverse_of_injective B
    (LinearMap.ker_eq_bot.mpr (output_inj.comp j))
  let T : End ℝ (Mat I) := LinearMap.id - (realTrace I).toLinearMap.smulRight (point C)
  have reps (x : Coord n) (t : ℝ) :
      statePath D C x t = point C + B (march t x) := by
    simp only [statePath,point,follow,B,LinearMap.comp_apply,map_add,add_assoc]
  refine ⟨B.comp ((velocity n).comp (G.comp T)),fun x t => ?_⟩
  have tr : (statePath D C x t).trace.re = 1 := (in_slice _).2
  have g : G (T (statePath D C x t)) = march t x := by
    change G (statePath D C x t - (statePath D C x t).trace.re • point C) = _
    rw [tr,one_smul,reps,add_sub_cancel_left]
    exact LinearMap.congr_fun e _
  change HasDerivAt (statePath D C x) (B (velocity n (G (T (statePath D C x t))))) t
  rw [g]
  have d := B.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (march_ode x t)
  exact (d.const_add (point C)).congr_of_eventuallyEq (Eventually.of_forall (reps x))

end

section
variable {n : ℕ}
abbrev Events (n : ℕ) := Fin (n+1) ⊕ Bool

def timesOf (n : ℕ) : Events n → ℝ
  | .inl k => k.val * (2*Real.pi)
  | .inr false => Real.pi/2
  | .inr true => Real.pi

def origin (n : ℕ) : Coord n := ((1,0),0)

def growth (i : Fin n) := (i.val : ℝ) + 2

theorem growth_step (i : Fin n) (k : ℕ) :
    Real.exp (rate i * (k * (2*Real.pi))) = growth i ^ k := by
  have h : rate i * (k * (2*Real.pi)) = k * Real.log (growth i) := by
    unfold rate growth
    field_simp [Real.pi_ne_zero]
  rw [h,Real.exp_nat_mul,Real.exp_log (by unfold growth; positivity)]

theorem repeated (x : Coord n) (k : Fin (n+1)) :
    march (timesOf n (.inl k)) x = (x.1,fun i => x.2 i * growth i ^ k.val) := by
  have z : Real.sin (k.val * (2*Real.pi)) = 0 := by
    simpa using Real.sin_add_nat_mul_two_pi 0 k.val
  simp [timesOf,march,z,Real.cos_nat_mul_two_pi,growth_step]
  funext i
  exact mul_comm _ _

theorem returns (x y : ℝ) (j : Events n) :
    march (n:=n) (timesOf n j) ((x,y),0) = match j with
      | .inl _ => ((x,y),0)
      | .inr false => ((-y,x),0)
      | .inr true => ((-x,-y),0) := by
  rcases j with m|(_|_)
  · rw [repeated]
    simp
    rfl
  · simp [timesOf,march]
    rfl
  · simp [timesOf,march]
    rfl

theorem separate {v : Fin n → ℝ} {c : ℝ}
    (h : ∀ k : Fin (n+1), (∑ i, v i * growth i ^ k.val) = c) : v = 0 := by
  have inj : Function.Injective (growth (n := n)) := by
    intro i j e
    exact Fin.ext (Nat.cast_injective (R:=ℝ) (add_right_cancel e))
  have z : (fun i => v i * (growth i - 1)) = 0 := by
    apply Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero inj
    intro k
    have w := sub_eq_zero.mpr ((h k.succ).trans (h k.castSucc).symm)
    rw [← Finset.sum_sub_distrib] at w
    refine Eq.trans (Finset.sum_congr rfl ?_) w
    intro i _
    rw [Fin.val_succ,show k.castSucc.val = k.val from rfl,pow_succ]
    ring
  funext i
  have p : 0 < growth i - 1 := by unfold growth; linarith [Nat.cast_nonneg (α := ℝ) i.val]
  exact (mul_eq_zero.mp (congrFun z i)).resolve_right p.ne'

end

end Unified.SharpSamples
