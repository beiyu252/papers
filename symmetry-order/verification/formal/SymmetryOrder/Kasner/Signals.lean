import SymmetryOrder.Kasner.Snapshots
import SymmetryOrder.Kasner.Moments

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner

/-!
# Response of the unshifted and nonlinear instruments

A reference rod R and a proper time t give the dimensionless ratio
x = R/t. The history below is an entire function of t and R. No
power, label or area of an evolving surface is sent to the receiver.
-/

open Directional Rate
open Powers (baseTerm response)

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

def signal (l : ℝ) (u : Sector) (t : Time) (R : ℝ) :=
  let P := apparatus.instrument p q t
  let K := (powers u).probe l (R/(t:ℝ))
  (Axes.S P K 0,Axes.O P K 0)

theorem record (s t : Time) (h : p ≠ q) (l : ℝ) (u : Sector) (R : ℝ) :
    let d := baseTerm l (R/(t:ℝ)) + response l (R/(t:ℝ)) * (powers u).det
    signal p q l u t R = (saved p q s/(1+d), d*saved p q s/(1+d)) ∧
    (signal p q l u t R).1 + (signal p q l u t R).2 = saved p q s := by
  obtain ⟨_,_,hi,he⟩ := transfer p q s t h
  dsimp only [signal]
  refine ⟨?_,he _ _⟩
  rw [(Axes.formula _ _ _).1,(Axes.formula _ _ _).2.1,Axes.signal,Axes.dist,sub_zero,
    Powers.moment,hi]

theorem blind (h : p ≠ q) (u v : Sector) :
    signal p q 0 u = signal p q 0 v := by
  funext t R
  rw [(record p q t t h 0 u R).1,(record p q t t h 0 v R).1]
  simp [response]

def invariant (l x i a : ℝ) := (squared i a - baseTerm l x) / response l x

theorem decoded (s t : Time) (h : p ≠ q) {l R : ℝ} (hl : 0 < l) (hr : 0 < R)
    (u : Sector) :
    invariant l (R/(t:ℝ)) (saved p q s) (signal p q l u t R).1 = (powers u).det := by
  have hi := (transfer p q s t h).2.1
  have he := (transfer p q s t h).2.2.1
  have hx : 0 < R/(t:ℝ) := div_pos hr t.property
  have h₁ : 0 < response l (R/(t:ℝ)) := by unfold response; positivity
  dsimp only [invariant,signal]
  rw [(Axes.formula _ _ _).1,he,(Axes.calibrated hi _).1,Powers.moment,
    add_sub_cancel_left,mul_div_cancel_left₀ _ h₁.ne']

theorem single (s t : Time) (h : p ≠ q) {l R : ℝ} (hl : 0 < l) (hr : 0 < R)
    (u : Sector) :
    ∃! v : Sector, (powers v).det =
      invariant l (R/(t:ℝ)) (saved p q s) (signal p q l u t R).1 := by
  rw [decoded p q s t h hl hr]
  exact ⟨u,rfl,fun _ hv => separate (Powers.det_injective hv)⟩

theorem distinguishes (t : Time) (h : p ≠ q) {l R : ℝ} (hl : 0 < l) (hr : 0 < R) :
    Function.Injective (fun u => (signal p q l u t R).1) := by
  intro u v e
  dsimp only at e
  apply separate
  apply Powers.det_injective
  rw [← decoded p q t t h hl hr,← decoded p q t t h hl hr v,e]

end SymmetryOrder.Kasner
