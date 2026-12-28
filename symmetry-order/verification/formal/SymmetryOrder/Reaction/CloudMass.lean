import SymmetryOrder.Reaction.Dust

noncomputable section

open Real Filter Topology MeasureTheory Set

namespace SymmetryOrder.Reaction.Cloud

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust

/-!
# A whole-body measurement from a regular centre to infinite radius
-/

variable {c t x G : ℝ} (h : 0 < time c t)
include h

theorem centre : ((body c).slice t).centre := by
  obtain ⟨a,b,d,e⟩ := Dust.regular h
  refine ⟨a,b,?_,e⟩
  have q := d.const_mul c
  rw [mul_zero] at q
  apply q.congr'
  filter_upwards with y
  change c*(R (time c t) y*U (time c t) y) = R (time c t) y*(c*U (time c t) y)
  ring

theorem active : (body c).active t :=
  ⟨⟨centre h,fun _ p => radial h p,fun _ p => good h p⟩,fun _ p => clock h p⟩

theorem outer : ((body c).slice t).surrounding 1 :=
  ⟨one_pos,fun _ p => vacuum h (one_pos.trans p) p⟩

theorem isolated : (body c).isolated t := by
  refine ⟨1,?_⟩
  filter_upwards [(timeD c t).continuousAt.eventually (lt_mem_nhds h)] with y hy
  exact outer hy

theorem unbounded : Tendsto ((body c).R t) atTop atTop :=
  Dust.unbounded _ h

theorem cut (p : 0 < x) (G : ℝ) :
    ((body c).slice t).value G x = c^2*2*(shape x)^3/(9*G) := by
  have v := (Dust.geometry h p).1
  have q := (geometry c (time c t) x 0).2.1
  let y := time c t
  let j := (body c).J t x
  change Jet.mass G (R y x) (R y x*j.u) (R y x*j.b) = _
  have a : j.round = (c*U y x)^2 := q
  rw [j.form v rfl,a]
  have f : R y x ^ 3 * U y x ^ 2 / (2*G) = 2*(shape x)^3/(9*G) := by
    have e := shell_value h p G
    let k := jet (time c t) x 0
    change Jet.mass G (R y x) (R y x*k.u) (R y x*k.b) = _ at e
    rw [k.form v rfl,(flat y x 0).2.1] at e
    exact e
  linear_combination c^2*f

def standard (G : ℝ) := 1024/(30375*G)

theorem net (g : 0 < G) :
    (body c).energy G t = c^2*standard G := by
  have k : (1:ℝ) < 2 := by norm_num
  change ((body c).slice t).entire ((body c).A t) G = _
  rw [Body.Line.entire,Body.Line.total _ (active h).1 (outer h) g k,
    cut h (one_pos.trans k)]
  norm_num [shape,standard]
  ring

theorem finite (p : 0 < c) (g : 0 < G) :
    IntegrableOn (((body c).slice t).cost ((body c).A t) G) (Ioi 0) ∧
    0 < (body c).energy G t ∧ HasDerivAt ((body c).energy G) 0 t := by
  refine ⟨((body c).finite_mass (active h) (isolated h) g).1,?_,?_⟩
  · rw [net h g]
    unfold standard
    positivity
  refine (body c).stationary g ?_ (isolated h)
  filter_upwards [(timeD c t).continuousAt.eventually (lt_mem_nhds h)] with y hy
  exact active hy

end SymmetryOrder.Reaction.Cloud
