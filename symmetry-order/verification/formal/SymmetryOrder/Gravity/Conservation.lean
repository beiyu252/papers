import SymmetryOrder.Gravity.SignedField
import SymmetryOrder.Gravity.Standards
import SymmetryOrder.Gravity.Volume

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# End-to-end conservation theorem, including the binding correction

The input to the central theorem is an equality of **sums** evaluated
from spatial geometry. The matter energy is corrected by exactly the
binding term. The unknown mass is not a parameter of Slice. A finite
and strictly positive result needs two further, independently testable
facts about the initial curve. No timelike symmetry is used.
-/

/-- On a family of histories with fixed endpoint data the added
boundary difference has zero first variation. -/
theorem endpoint_variation {X Y : Type*} (S : X → ℝ) (F : Y → ℝ)
    (a b : X → Y) (curve : ℝ → X)
    (ha : ∀ᶠ t in 𝓝 0, a (curve t) = a (curve 0))
    (hb : ∀ᶠ t in 𝓝 0, b (curve t) = b (curve 0)) (v : ℝ) :
    HasDerivAt (fun t => S (curve t) + (F (b (curve t)) - F (a (curve t)))) v 0 ↔
    HasDerivAt (fun t => S (curve t)) v 0 := by
  constructor
  · intro h
    apply (h.sub_const (F (b (curve 0)) - F (a (curve 0)))).congr_of_eventuallyEq
    filter_upwards [ha,hb] with t ht hu
    simp only [ht,hu,add_sub_cancel_right]
  · intro h
    apply (h.add_const (F (b (curve 0)) - F (a (curve 0)))).congr_of_eventuallyEq
    filter_upwards [ha,hb] with t ht hu
    simp only [ht,hu]

namespace Standards.Lab
variable (D : Lab)

lemma exterior_spin (L : ℝ) : (D.body L).spinSq ((3*D.inner L)^3) =
    1-3*D.G*D.M/(3*D.inner L) := by
  have hi := D.inner_pos L
  have h3 : 0 < 3*D.inner L := by positivity
  have ho : (2*D.inner L)^3 ≤ (3*D.inner L)^3 := by gcongr; linarith
  rw [(D.body L).spin_law (pow_pos h3 3),Cluster.u,Field.Source.radius_cube' h3]
  change 1-3*(D.G*D.m L _ / _) = _
  rw [D.outside ho]
  ring

/-- The comparison uses the gyro readings of the constructed solutions. -/
theorem physical_standard (F : ℝ → ℝ → ℝ)
    (orbit : ∀ r t, 6*D.G*D.M < r → 6*D.G*D.M < t →
      F r (1-3*D.G*D.M/r) = F t (1-3*D.G*D.M/t))
    (weak : Tendsto (fun L => F (3*D.inner L) ((D.body L).spinSq ((3*D.inner L)^3)) /
        D.labEnergy L) atTop (𝓝 1)) (L : ℝ) :
    F (3*D.inner L) ((D.body L).spinSq ((3*D.inner L)^3)) = D.M := by
  simp_rw [D.exterior_spin] at weak ⊢
  exact D.unique F orbit weak (by linarith [D.inner_gt L,D.inner_pos L])

end Standards.Lab

namespace Cluster

variable {G : ℝ} (C : Cluster G)

lemma detectable {s : ℝ} (h : C.total s ≠ 0) : ∃ x ≥ 0, 0 < C.m x := by
  by_contra! contra
  have hm (x : ℝ) (hx : 0 < x) : C.m x = 0 :=
    le_antisymm (contra x hx.le) (C.mass_nn hx.le)
  have hp (x : ℝ) (hx : 0 < x) : C.p x = 0 := by
    have eqn : (fun _ => (0:ℝ)) =ᶠ[𝓝 x] C.m :=
      (lt_mem_nhds hx).mono fun y hy => (hm y hy).symm
    exact ((C.deriv x hx).congr_of_eventuallyEq eqn).unique (hasDerivAt_const x _)
  have empty {f : ℝ → ℝ} (e : ∀ x > 0, f x = 0) : integralPlus f = 0 := by
    rw [integralPlus_congr (g := fun _ => 0) e]
    simp [integralPlus]
  apply h
  unfold total DS DO
  rw [empty (f := fun x => 4*π/(3*s^3)*C.weight x*phi (s^2*|C.A x|))
    (by intro x hx; simp [A,hp x hx,phi]),zero_add]
  exact empty (by intro x hx; simp [B,hm x hx,hp x hx,phi])

end Cluster

namespace Slice
open Frame Frame.Axis
variable {G : ℝ} (S : Slice G)

/-- An instrument is either parallel transport on an actual free orbit or
two opposite tidal measurements. The instrument contains no charge or
asymptotic mass datum. -/
def LocalReadout (x value : ℝ) : Prop :=
  (∃ (J : Jet) (γ v : ℝ), 0 < γ ∧ v ≠ 0 ∧ J.h = S.q x / radius x ∧
    J.kt = S.kt x ∧ J.ein ray ray = 0 ∧ J.acceleration γ v = 0 ∧
    γ^2*(1-v^2) = 1 ∧
    value = radius x / (3*G) * (1-(J.coupling γ v/(γ*v/radius x))^2)) ∨
  (∃ b m γ v : ℝ, 0 < γ ∧ v ≠ 0 ∧ γ^2*(1-v^2) = 1 ∧
    value = radius x^3 * infer b (tide b m (S.kt x) γ v)
      (tide b m (S.kt x) γ (-v)) γ v / (2*G))

lemma instrument_exists (x : ℝ) : ∃ value, S.LocalReadout x value :=
  ⟨_,.inr ⟨0,0,2,√3/2,by norm_num,by positivity,by
    rw [div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)];norm_num,rfl⟩⟩

theorem instrument_exact {x value : ℝ} (hx : 0 < x) (h : S.LocalReadout x value) :
    value = S.enclosed x := by
  rcases h with ⟨J,γ,v,hγ,hv,hh,hk,hpr,free,hn,rfl⟩|⟨b,m,γ,v,hγ,hv,_,rfl⟩
  · rw [← S.q_eq hx] at hh
    exact S.cluster.gyro_mass hx hγ hv hh (hk.trans (S.tangent_eq hx)) hpr free hn
  · rw [S.tangent_eq hx]
    exact S.cluster.tidal_mass hx b m hγ.ne' hv

theorem observations {L : ℝ → ℝ}
    (measure : ∀ᶠ x in atTop, S.LocalReadout x (L x)) :
    Tendsto (fun x => ENNReal.ofReal (L x)) atTop (𝓝 S.gravitating) ∧
    Tendsto (estimate G S.measured) atTop (𝓝 S.gravitating) ∧
    S.gravitating + S.binding = S.properMatter := by
  refine ⟨?_,S.measured_limit,S.proper_split⟩
  rw [S.energy_identity]
  apply S.cluster.spin_limit.congr'
  filter_upwards [measure,eventually_gt_atTop (0:ℝ)] with x h hx
  rw [S.instrument_exact hx h,S.cluster.spin_is_mass hx]
  rfl

theorem physical {T : Type*} (e : T → Slice G) (t₀ : T)
    (conserved : ∀ t s, 0 < s → (e t).measured s = (e t₀).measured s)
    (bounded : Cluster.tailBound (e t₀).measured)
    (visible : ∃ s > 0, (e t₀).measured s ≠ 0) :
    ∃! M : ℝ, 0 < M ∧ ∀ t,
      (e t).gravitating = ENNReal.ofReal M ∧
      ENNReal.ofReal M + (e t).binding = (e t).properMatter ∧
      Tendsto (estimate G (e t).measured) atTop (𝓝 (ENNReal.ofReal M)) ∧
      (∀ L : ℝ → ℝ, (∀ᶠ x in atTop, (e t).LocalReadout x (L x)) →
        Tendsto L atTop (𝓝 M)) := by
  have ht : ∀ t, (e t).measured = (e t).cluster.total := fun t => funext (e t).measured_eq
  rw [ht] at bounded
  obtain ⟨s,_,hv⟩ := visible
  rw [ht] at hv
  have hh (t : T) (u : ℝ) (hu : 0 < u) : (e t).cluster.total u = (e t₀).cluster.total u :=
    (ht t ▸ ht t₀ ▸ conserved t u hu)
  obtain ⟨M,⟨hp,he⟩,_⟩ := Cluster.physical_energy_conservation
    (fun t => (e t).cluster) t₀ hh bounded ((e t₀).cluster.detectable hv)
  refine ⟨M,⟨hp,fun t => ?_⟩,?_⟩
  · have hM := (e t).energy_identity.trans (he t).1
    refine ⟨hM,hM ▸ (e t).proper_split,hM ▸ (e t).measured_limit,?_⟩
    intro L hL
    apply (he t).2.congr'
    filter_upwards [hL,eventually_gt_atTop (0:ℝ)] with x h hx
    exact ((e t).instrument_exact hx h).symm
  · intro m hm
    have eqn := (hm.2 t₀).1.symm.trans ((e t₀).energy_identity.trans (he t₀).1)
    simpa [ENNReal.toReal_ofReal hm.1.le,ENNReal.toReal_ofReal hp.le] using
      congrArg ENNReal.toReal eqn

theorem static_physical {T : Type*} (e : T → Slice G) (t₀ : T)
    (same : ∀ t u x, 0 < x → (e t).q x = (e u).q x)
    (bounded : Cluster.tailBound (e t₀).measured)
    (visible : ∃ s > 0, (e t₀).measured s ≠ 0) :
    ∃ M : ℝ, 0 < M ∧ ∀ t, (e t).gravitating = ENNReal.ofReal M ∧
      ENNReal.ofReal M + (e t).binding = (e t).properMatter := by
  obtain ⟨M,⟨h,hM⟩,_⟩ := physical e t₀
    (fun t s _ => static_total e same t t₀ s) bounded visible
  exact ⟨M,h,fun t => ⟨(hM t).1,(hM t).2.1⟩⟩

end Slice

end SymmetryOrder.Radial

end
