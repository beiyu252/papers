import SymmetryOrder.Gravity.Surface
import Mathlib.Analysis.SpecificLimits.Basic

noncomputable section

open Filter Real MeasureTheory
open scoped Topology

namespace SymmetryOrder.Radial.Surface

open Directions

/-!
# Frozen collars and homothetic collars

A chosen family can be aggregated on compact spaces or compared along
an end. For homothetic motion, the same exact comparison holds for
nonround shapes. The limit test uses just one finite baseline mass.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]

structure Collar (X V : Type*) [MeasurableSpace X] [AddCommGroup V] [Module ℝ V] where
  μ : Measure X
  g : ℝ → ℝ → X → Directions.Metric V
  N : ℝ → X → ℝ
  v : X → V
  w : X → V
  s : X → V

def Collar.read (C : Collar X V) (G t : ℝ) := mass G C.μ (density C.g C.v C.w) C.N (width C.g C.s) t
def Collar.fixed (C : Collar X V) :=
  ∀ t u z x v, (C.g t z x).form v v = (C.g u z x).form v v

theorem family {I Z : Type*} (C : I → Collar X V) (G t u : ℝ)
    (F : (I → ℝ) → Z) (h : ∀ i, (C i).fixed) :
    (∀ i, sums (C i).g 1) ∧
    F (fun i => (C i).read G t) = F (fun i => (C i).read G u) := by
  have hc := fun i => frozen _ 1 (h i)
  refine ⟨hc,congrArg F (funext fun i => ?_)⟩
  exact static_mass G _ _ _ _ _ _ one_pos (hc i) t u

structure Reference (X : Type*) [MeasurableSpace X] where
  μ : Measure X
  J : ℝ → X → ℝ
  B : X → ℝ
  positive : ∀ x, 0 < J 0 x
  width : ∀ x, 0 < B x
  finite : Integrable (J 0) μ
  curvature : Integrable (fun x =>
    (deriv (fun z => J z x) 0 / (B x * J 0 x))^2 * J 0 x) μ

namespace Reference

variable (S : Reference X)

def A := ∫ x, S.J 0 x ∂S.μ
def C := ∫ x, (deriv (fun z => S.J z x) 0 / (S.B x * S.J 0 x))^2 * S.J 0 x ∂S.μ
def scaled (a : ℝ → ℝ) (t z : ℝ) (x : X) := (a t)^2 * S.J z x
def scaledWidth (a : ℝ → ℝ) (t : ℝ) (x : X) := a t * S.B x
def moving (a : ℝ → ℝ) (G t : ℝ) :=
  mass G S.μ (S.scaled a) (fun _ _ => 1) (S.scaledWidth a) t

variable {a : ℝ → ℝ} {t u G : ℝ}

theorem scaled_area (a : ℝ → ℝ) (t : ℝ) :
    area S.μ (S.scaled a) t = (a t)^2*S.A := by
  unfold area scaled A
  rw [integral_const_mul]

theorem scaled_bending (ha : 0 < a t) (hd : DifferentiableAt ℝ a t) :
    bending S.μ (S.scaled a) (fun _ _ => 1) (S.scaledWidth a) t =
      4*(deriv a t)^2*S.A - S.C := by
  unfold bending A C
  rw [← integral_const_mul,← integral_sub (S.finite.const_mul _) S.curvature]
  apply integral_congr_ae
  filter_upwards with x
  have hj := S.positive x
  have hb := S.width x
  have e₁ : normal (S.scaled a) (fun _ _ => 1) t x = 2*deriv a t/a t := by
    simp only [normal,scaled]
    erw [((hd.hasDerivAt.pow 2).mul_const (S.J 0 x)).deriv]
    norm_num
    field_simp
  have e₂ : mean (S.scaled a) (S.scaledWidth a) t x =
      (deriv (fun z => S.J z x) 0 / (S.B x * S.J 0 x))/a t := by
    unfold mean scaled scaledWidth
    rw [deriv_const_mul_field]
    field_simp
  rw [e₁,e₂,scaled]
  field_simp
  ring

theorem scaled_mass (ha : 0 < a t) (hd : DifferentiableAt ℝ a t) (G : ℝ) :
    S.moving a G t = a t * hawking G S.A (-S.C) +
      a t * radius S.A^3/(2*G) * (deriv a t)^2 := by
  have hA : 0 ≤ S.A := integral_nonneg fun x => (S.positive x).le
  have hR : radius (a t^2*S.A) = a t * radius S.A := by
    rw [radius,radius,mul_div_assoc,sqrt_mul (sq_nonneg _),sqrt_sq ha.le]
  have e : (radius S.A)^2 = S.A/(4*π) := Real.sq_sqrt (by positivity)
  rw [moving,mass,S.scaled_area,S.scaled_bending ha hd,hawking,hawking,hR,
    pow_succ (radius S.A) 2,e]
  by_cases hg : G = 0
  · simp [hg]
  field_simp
  ring

theorem compare (ht : 0 < a t) (hu : 0 < a u) (dt : DifferentiableAt ℝ a t)
    (du : DifferentiableAt ℝ a u) (G : ℝ) :
    S.moving a G t - a t/a u*S.moving a G u =
      a t * radius S.A^3/(2*G)*((deriv a t)^2-(deriv a u)^2) := by
  rw [S.scaled_mass ht dt,S.scaled_mass hu du]
  by_cases hg : G = 0
  · simp [hg,hawking]
  field_simp
  ring

theorem end_iff (s : ℝ → Reference X) {E M : ℝ}
    (hg : 0 < G) (ht : 0 < a t) (hu : 0 < a u) (dt : DifferentiableAt ℝ a t)
    (du : DifferentiableAt ℝ a u)
    (hr : Tendsto (fun x => radius (s x).A) atTop atTop)
    (hm : Tendsto (fun x => (s x).moving a G u) atTop (𝓝 M)) :
    Tendsto (fun x => (s x).moving a G t) atTop (𝓝 E) ↔
      (deriv a t)^2 = (deriv a u)^2 ∧ E = a t/a u*M := by
  have hscale (eq : (deriv a t)^2 = (deriv a u)^2) :
      Tendsto (fun x => (s x).moving a G t) atTop (𝓝 (a t/a u*M)) := by
    apply (hm.const_mul (a t/a u)).congr
    intro x
    have e := (s x).compare ht hu dt du G
    rw [eq,sub_self,mul_zero] at e
    exact (sub_eq_zero.mp e).symm
  constructor
  · intro h
    have hdiv : Tendsto (fun x => a t * radius (s x).A^3) atTop atTop :=
      ((tendsto_pow_atTop (by decide : 3 ≠ 0)).comp hr).const_mul_atTop ht
    have hh := ((h.sub (hm.const_mul (a t/a u))).const_mul (2*G)).div_atTop hdiv
    have hz : Tendsto (fun _ : ℝ => (deriv a t)^2-(deriv a u)^2) atTop (𝓝 0) := by
      apply hh.congr'
      filter_upwards [hr.eventually (eventually_gt_atTop (0:ℝ))] with x hx
      simp only [(s x).compare ht hu dt du G]
      field_simp
    have he := sub_eq_zero.mp (tendsto_nhds_unique tendsto_const_nhds hz)
    exact ⟨he,tendsto_nhds_unique h (hscale he)⟩
  · rintro ⟨eq,rfl⟩
    exact hscale eq

end Reference

end SymmetryOrder.Radial.Surface
