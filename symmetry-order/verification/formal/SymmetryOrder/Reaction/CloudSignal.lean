import SymmetryOrder.Reaction.MassSource
import SymmetryOrder.Reaction.Axial

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Cloud

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust
open Rate

/-!
# Two vacuum gains, internal stress calibration, and a changing radius

The exterior shell carries no probe matter. The stress reference
is obtained from the body, with the same preparation in both settings.
-/

def measurement (G R i : ℝ) (p : Pair) :=
  R^3 * √((5/9)*(i*p.intercept-1))/(2*G)

variable {c x G t : ℝ} (h : 0 < time c t) (g : 0 < G) (p : 1 < x)

include h g p

theorem shape_law :
    let M := body c
    let j := M.J t x
    M.energy G t = M.R t x^3*j.round/(2*G) ∧
    M.R t x^6 * spread (gauss j.spatial j.speeds) = (36/5)*G^2*(M.energy G t)^2 := by
  have a := (body c).cut (active h) (outer h) p g
  have b := (Dust.geometry h (one_pos.trans p)).1
  have w : (body c).energy G t = (body c).R t x^3*((body c).J t x).round/(2*G) :=
    a.trans (((body c).J t x).form b rfl G)
  refine ⟨w,?_⟩
  dsimp only
  rw [w,(Tidal.spread_eq (vacuum h (one_pos.trans p) p)).2]
  field_simp
  ring

theorem recover {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)
    {i : ℝ} (hi : 0 < i) (eq : i = P.I)
    (T : Meter) (r : Tri) (q : ball r) (b : ℝ) :
    let M := body c
    let j := M.J t x
    let s : Sample := ⟨j.spatial,j.speeds,T,r,q⟩
    measurement G (M.R t x) i (pair P s 0 b) = M.energy G t := by
  let j := (body c).J t x
  let s : Sample := ⟨j.spatial,j.speeds,T,r,q⟩
  obtain ⟨l,v⟩ := Tidal.spread_eq (vacuum h (one_pos.trans p) p)
  have a : s.trace = 0 := l
  have z : s.shearCost = 9/5*j.round^2 := v
  have d : i*(pair P s 0 b).intercept-1 = 9/5*j.round^2 := by
    rw [intercept,← eq,mul_div_cancel₀ _ hi.ne',a,z]
    ring
  have pn : 0 ≤ j.round := by
    rw [show j.round = _ from (geometry c (time c t) x 0).2.1]
    exact sq_nonneg _
  change measurement G _ i (pair P s 0 b) = _
  rw [measurement,d,show (5/9:ℝ)*(9/5*j.round^2) = j.round^2 by ring,
    Real.sqrt_sq pn,(shape_law h g p).1]

end SymmetryOrder.Reaction.Cloud
