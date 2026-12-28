import SymmetryOrder.Reaction.Latitude

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Closed

/-!
# A two-way comparison at unrelated initial data

There is no evolution, isolation or conservation hypothesis in this file.
The only gravitational equation here is the normal constraint.
-/

structure Event where
  scale : ℝ
  rate : ℝ
  r : Tri
  hs : 0 < scale
  legal : ball r
  normal : 3*(1+rate^2)/scale^2 = (rho scale).mean r

namespace Event

open Intrinsic

variable (x y : Event)

def energy (G k : ℝ) := spatialLaw G k V 1 x.scale x.scale x.scale x.rate x.rate x.rate
  (diagonal (1/x.scale^2) (1/x.scale^2) (1/x.scale^2))
def I := (contrast x.r x.legal).I

theorem polarization : x.r.2.2 = 3*x.rate^2 :=
  (required x.hs x.r (v := x.rate)).mp (by rw [contraction]; exact x.normal)

theorem longitudinal : √(norm2 x.r - 2*x.I) = 3*x.rate^2 := by
  have a : norm2 x.r - 2*x.I = (3*x.rate^2)^2 := by
    rw [I,mixed,sq_components,← x.polarization]
    ring
  rw [a,Real.sqrt_sq (by positivity)]

variable {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k)
include g hk

theorem test :
    x.energy G k / x.scale = V * (3 + √(norm2 x.r - 2*x.I)) := by
  rw [energy,friedmann hk x.hs one_pos,div_one,g,div_one,
    abs_of_pos (show 0 < 1 + x.rate^2 by positivity),x.longitudinal]
  have e := x.hs
  field_simp

theorem inverse :
    x.I = (norm2 x.r-(x.energy G k / x.scale / V-3)^2)/2 := by
  rw [x.test g hk,mul_div_cancel_left₀ _ vol.ne',add_sub_cancel_left,x.longitudinal,
    ← x.polarization,I,mixed,sq_components]
  ring

theorem iff_equal (same : norm2 x.r = norm2 y.r) :
    x.I = y.I ↔ x.energy G k / x.scale = y.energy G k / y.scale := by
  constructor
  · intro h
    rw [x.test g hk,y.test g hk,h,same]
  intro h
  rw [x.inverse g hk,y.inverse g hk,h,same]

theorem necessity (same : x.I = y.I) :
    x.energy G k / x.scale = y.energy G k / y.scale ↔ norm2 x.r = norm2 y.r := by
  refine ⟨?_,fun h => (x.iff_equal y g hk h).mp same⟩
  intro h
  rw [x.inverse g hk,y.inverse g hk,h] at same
  linarith

def low : Event := ⟨1,1/4,(1/2,0,3/16),one_pos,by norm_num [ball,sq_components],
  by norm_num [rho,Meter.mean,axis,inner3]⟩

def high : Event := ⟨1,1/2,(1/2,0,3/4),one_pos,by norm_num [ball,sq_components],
  by norm_num [rho,Meter.mean,axis,inner3]⟩

theorem distinct :
    low.I = 1/8 ∧ high.I = 1/8 ∧ low.scale = high.scale ∧
    low.energy G k ≠ high.energy G k := by
  have a : low.I = 1/8 := by norm_num [I,low,mixed]
  have b : high.I = 1/8 := by norm_num [I,high,mixed]
  have m := low.necessity high g hk (a.trans b.symm)
  refine ⟨a,b,rfl,?_⟩
  intro h
  have p := m.mp (by rw [h]; rfl)
  norm_num [low,high,sq_components] at p

end Event
end SymmetryOrder.Reaction.Closed
