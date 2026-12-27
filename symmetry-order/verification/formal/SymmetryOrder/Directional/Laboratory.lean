import SymmetryOrder.Directional.Physical
import SymmetryOrder.Directional.MatterMeter

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

open MeasureTheory Filter Topology
open Axes (Six)

/-!
# Starting directly from the field equations on an open time interval

Densities are part of the observed data. The detector records the
geometry and Maxwell observables, leaving inference of dust to the proof.
-/

structure Laboratory (Ω : Type*) [MeasurableSpace Ω] (J : Set ℝ) where
  path : Ω → Path
  L : Ω → ℝ → ℝ
  N : ℝ → ℝ
  Λ : ℝ
  region : OrdConnected J
  interior : IsOpen J
  clock : ContinuousOn N J
  field : ∀ x, ∀ s ∈ J, (path x).Physical (N s) Λ (L x s) s
  separate : ∀ x y, (∀ t ∈ J, (path x).read t = (path y).read t ∧ L x t = L y t) → x = y
  observe : ∀ t ∈ J, Measurable (fun x => (path x).read t)

namespace Laboratory

variable {Ω : Type*} [MeasurableSpace Ω] {J : Set ℝ} (M : Laboratory Ω J)

theorem infer_dust (x : Ω) (t : ℝ) (ht : t ∈ J) : M.L x t = (M.path x).dust M.Λ t :=
  (Path.reduce.mp (M.field x t ht)).2

theorem hidden {p q : Path} {t : ℝ} (Λ : ℝ) (e : p.read t = q.read t) :
    p.dust Λ t = q.dust Λ t := by
  have a : p.x t = q.x t := congrFun e .X
  have b : p.y t = q.y t := congrFun e .Y
  have u : p.U t = q.U t := congrFun e .U
  have v : p.V t = q.V t := congrFun e .V
  have g : p.E t = q.E t := congrFun e .E
  have h : p.B t = q.B t := congrFun e .B
  rw [Path.dust,Path.dust,Path.light,Path.light,a,b,u,v,g,h]

def sample : Sample Ω J where
  path := M.path
  N := M.N
  Λ := M.Λ
  region := M.region
  clock := M.clock
  coupled x t ht := (Path.reduce.mp (M.field x t ht)).1
  separate x y h := by
    apply M.separate
    intro t ht
    exact ⟨h t ht,(M.infer_dust x t ht).trans
      ((hidden _ (h t ht)).trans (M.infer_dust y t ht).symm)⟩
  observe := M.observe

theorem balance (x : Ω) (s : J) :
    let v := M.path x
    HasDerivAt (M.L x) (M.N s*(-(2*v.U s+v.V s)*M.L x s)) s := by
  have e : M.L x =ᶠ[𝓝 (s:ℝ)] (M.path x).dust M.Λ :=
    (eventually_mem_set.mpr (M.interior.mem_nhds s.property)).mono fun u hu => M.infer_dust x u hu
  dsimp only
  rw [M.infer_dust x s s.property]
  exact (Path.dust_rate (M.sample.coupled x s s.property)).congr_of_eventuallyEq e

theorem rest {x : Ω} {a b : ℝ} (fixed : ∀ t ∈ J, (M.path x).a t = a ∧ (M.path x).b t = b)
    (s : J) : (M.path x).U s = 0 ∧ (M.path x).V s = 0 := by
  have h := M.field x s s.property
  have f : (M.path x).a =ᶠ[𝓝 (s:ℝ)] fun _ => a :=
    (eventually_mem_set.mpr (M.interior.mem_nhds s.property)).mono fun u hu => (fixed u hu).1
  have g : (M.path x).b =ᶠ[𝓝 (s:ℝ)] fun _ => b :=
    (eventually_mem_set.mpr (M.interior.mem_nhds s.property)).mono fun u hu => (fixed u hu).2
  have u := h.ha.unique ((hasDerivAt_const _ a).congr_of_eventuallyEq f)
  have v := h.hb.unique ((hasDerivAt_const _ b).congr_of_eventuallyEq g)
  exact ⟨(mul_eq_zero.mp ((mul_eq_zero.mp u).resolve_right h.ah.ne')).resolve_left h.lapse.ne',
    (mul_eq_zero.mp ((mul_eq_zero.mp v).resolve_right h.bh.ne')).resolve_left h.lapse.ne'⟩

end Laboratory

end SymmetryOrder.Directional.Berger.Matter
