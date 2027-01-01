import Unified.SamplingInverse

/-!
The base ellipse stays in the full-rank chart at all times. All sufficiently close initial conditions remain positive definite on any one prescribed compact time set.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
open scoped ComplexOrder
variable {H : Outputs I → ℝ}

def Safe (H : Outputs I → ℝ) (x : Outputs I) : Prop :=
  ∀ᶠ u in 𝓝 x, Fits H u ∧ (point u).PosDef

theorem full_rank (h : Valid H 0) : Safe H 0 := by
  have a : Continuous (point (I := I)) :=
    continuous_const.add (outputMap I).toContinuousLinearMap.continuous
  have c : Continuous (fun x : Outputs I => (point x).det) := a.matrix_det
  have d : (point (0 : Outputs I)).det ≠ 0 := by
    have n : (Fintype.card I : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    simp [point,mixed,n]
  filter_upwards [h,c.continuousAt.eventually_ne d] with x hx e
  exact ⟨hx,hx.2.choose.1.posDef_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr e))⟩

def CircleSafe (H : Outputs I → ℝ) (C P Q : Outputs I) : Prop :=
  ∀ t : ℝ, Safe H (C + (Real.cos t • P + Real.sin t • Q))

theorem all_phases {C P Q : ℝ → Outputs I}
    (h : Valid H 0) (c : Continuous C) (p : Continuous P) (q : Continuous Q)
    (cz : C 0 = 0) (pz : P 0 = 0) (qz : Q 0 = 0) :
    ∀ᶠ r in 𝓝 0, CircleSafe H (C r) (P r) (Q r) := by
  let K := Icc (-1:ℝ) 1
  let V (r : ℝ) (u : ℝ × ℝ) := C r + (u.1 • P r + u.2 • Q r)
  have k : IsCompact (K ×ˢ K) := isCompact_Icc.prod isCompact_Icc
  have j : ∀ᶠ r in 𝓝 0, ∀ u ∈ K ×ˢ K, Safe H (V r u) := by
    apply k.eventually_forall_of_forall_eventually
    intro u _
    have e : V 0 u = 0 := by simp [V,cz,pz,qz]
    have w : Continuous (fun z : ℝ × (ℝ × ℝ) => V z.1 z.2) := by unfold V; fun_prop
    exact (w.tendsto' (0,u) 0 e).eventually (Filter.Eventually.eventually_nhds (full_rank h))
  filter_upwards [j] with r hr t
  exact hr (Real.cos t,Real.sin t) ⟨abs_le.mp (Real.abs_cos_le_one _),
    abs_le.mp (Real.abs_sin_le_one _)⟩

end

section
theorem full_frame (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (hd : 2 ≤ Fintype.card I) :
    ∃ H C P Q c k, Frame (I:=I) H C P Q c k ∧ CircleSafe H C P Q := by
  obtain ⟨a,b,ne⟩ := Fintype.exists_pair_of_one_lt_card hd
  obtain ⟨H,h⟩ := chart I
  let U := loc a b 1
  let V := loc a b Complex.I
  let C (r : ℝ) := (3*r/5) • V
  let P (r : ℝ) := (4*r/5) • U
  let Q (r : ℝ) := (2*r/5) • V
  have pn : U ≠ 0 := by
    intro e
    have z := pair_free ne (x := 1) (y := 0) (by rw [one_smul,zero_smul,add_zero]; exact e)
    exact one_ne_zero z.1
  have near : ∀ᶠ r in 𝓝 (0:ℝ), Valid H (C r + P r) ∧ Valid H (C r + Q r) ∧
      Valid H (C r - P r) := by
    refine (around h (fun r => C r + P r) ?_ ?_).and
      ((around h (fun r => C r + Q r) ?_ ?_).and (around h (fun r => C r - P r) ?_ ?_))
    all_goals first | (dsimp [C,P,Q]; fun_prop) | simp [C,P,Q]
  have all : ∀ᶠ r in 𝓝 (0:ℝ), CircleSafe H (C r) (P r) (Q r) :=
    all_phases h (by unfold C; fun_prop) (by unfold P; fun_prop) (by unfold Q; fun_prop)
      (by simp [C]) (by simp [P]) (by simp [Q])
  obtain ⟨r,hr,⟨⟨p,q,s⟩,safe⟩,w,g⟩ := radius h pn (near.and all)
  refine ⟨H,C r,P r,Q r,H (r • U),r/25 * fderiv ℝ H (r • U) U,⟨?_,mul_ne_zero (by positivity : r/25 ≠ 0) g,?_,?_,?_⟩,safe⟩
  · intro u v e
    unfold P Q at e
    rw [smul_smul,smul_smul] at e
    obtain ⟨hu,hv⟩ := pair_free ne e
    exact ⟨(mul_eq_zero.mp hu).resolve_right (by positivity),
      (mul_eq_zero.mp hv).resolve_right (by positivity)⟩
  · convert scaled_hit ne hr w (x:=4) (y:=3) (by norm_num) p (add_comm _ _) using 1 <;> norm_num
  · have e : C r + Q r = (0*r/5) • U + (5*r/5) • V := by unfold C Q; module
    convert scaled_hit ne hr w (x:=0) (y:=5) (by norm_num) q e using 1 <;> norm_num
  · have e : C r - P r = (-4*r/5) • U + (3*r/5) • V := by unfold C P; module
    convert scaled_hit ne hr w (x:=-4) (y:=3) (by norm_num) s e using 1 <;> norm_num

variable {n : ℕ}

theorem full_system (hd : 2 ≤ Fintype.card I) (hn : Fintype.card I ^ 2 = n+3) :
    ∃ W : System I n, ∀ t, Safe W.H (follow W.D W.C (origin n) t) := by
  obtain ⟨H,C,P,Q,c,k,h,u⟩ := full_frame I hd
  have size : finrank ℝ (Outputs I) = 2+n := by
    have e := tangent_dimension (I:=I)
    rw [← (zBasis I).finrank_eq]
    omega
  let l := (fderiv ℝ H (C+P)).toLinearMap
  have nz : l P ≠ 0 := by
    have t := h.start.2.2 1 0
    rw [one_smul,zero_smul,add_zero] at t
    change fderiv ℝ H (C+P) P ≠ 0
    rw [t]
    exact mul_ne_zero h.nz (by norm_num)
  obtain ⟨D,g⟩ := tilted size h.free nz
  refine ⟨⟨H,C,P,Q,c,k,D,h,g⟩,fun t => ?_⟩
  have e : march t (origin n) = ((Real.cos t,Real.sin t),0) := by
    simp [march,origin]
    rfl
  change Safe H (C + D (march t (origin n)))
  rw [e,g.pair]
  exact u t

end

section
open scoped ComplexOrder
variable {n : ℕ} {W : System I n} {K : Set ℝ}

def Usable (W : System I n) (K : Set ℝ) (p : Parameters n) : Prop :=
  (∀ j, Fits W.H (observation W p j)) ∧ ¬ Rigid (statePath W.D W.C p.2.1) ∧
  ∀ s ∈ K, State (statePath W.D W.C p.2.1 s) ∧ (statePath W.D W.C p.2.1 s).PosDef

theorem usable (safe : ∀ t, Safe W.H (follow W.D W.C (origin n) t)) (k : IsCompact K) :
    ∀ᶠ p in 𝓝 (centre W), Usable W K p := by
  have near : ∀ᶠ x in 𝓝 (origin n), ∀ s ∈ K,
      State (statePath W.D W.C x s) ∧ (statePath W.D W.C x s).PosDef := by
    apply k.eventually_forall_of_forall_eventually
    intro s _
    have c : ContinuousAt (fun q : Coord n × ℝ => follow W.D W.C q.1 q.2) (origin n,s) :=
      (follow_analytic analyticAt_snd analyticAt_fst).continuousAt
    exact (c.eventually (safe s)).mono fun q h => ⟨h.1.2.choose,h.2⟩
  have coord : Tendsto (fun p : Parameters n => p.2.1) (𝓝 (centre W)) (𝓝 (origin n)) :=
    continuous_snd.fst.tendsto _
  have test : ∀ᶠ p in 𝓝 (centre W), ∀ j, Fits W.H (observation W p j) :=
    Filter.eventually_all.mpr fun j =>
      (observe_analytic W _ j).continuousAt.eventually (base_hits W j).1
  exact test.and (coord.eventually ((open_failure W).and near))

variable {J : Type}

def Failure (L : End ℝ (Mat I)) (K : Set ℝ) (t : J → ℝ) : Prop :=
  ∃ (A : ℝ → Mat I) (c : ℝ), Follows L A ∧ ¬ Rigid A ∧
    (∀ s ∈ K, State (A s) ∧ (A s).PosDef) ∧ ∀ j, Reading (A (t j)) c

theorem local_failure (safe : ∀ t, Safe W.H (follow W.D W.C (origin n) t))
    {L : End ℝ (Mat I)} (ode : ∀ x, Follows L (statePath W.D W.C x)) (k : IsCompact K) :
    ∀ᶠ t in 𝓝 (timesOf n), Failure L K t := by
  have dim : finrank ℝ (Coord n × ℝ) = finrank ℝ (Events n → ℝ) := by
    simp [Coord,Events,finrank_prod]
    omega
  have h := vary dim (t := timesOf n) (x := (origin n,W.c))
    (residual_analytic W) (zero_error W) (nonsingular W) (usable safe k)
  filter_upwards [h] with t ht
  obtain ⟨⟨x,c⟩,⟨hit,fail,pos⟩,e⟩ := ht
  refine ⟨_,c,ode x,fail,pos,fun j => ?_⟩
  have r := (hit j).2
  have w : W.H (observation W (t,x,c) j) = c := sub_eq_zero.mp (congrFun e j)
  rw [w] at r
  exact r

theorem bad_open (hd : 2 ≤ Fintype.card I) (hn : Fintype.card I ^ 2 = n+3) :
    ∃ L : End ℝ (Mat I), ∀ K : Set ℝ, IsCompact K → ∀ᶠ t in 𝓝 (timesOf n), Failure L K t := by
  obtain ⟨W,s⟩ := full_system hd hn
  obtain ⟨L,hL⟩ := realize W.D W.C W.lift.inj
  exact ⟨L,fun _ k => local_failure s hL k⟩

end

end Unified.SharpSamples
