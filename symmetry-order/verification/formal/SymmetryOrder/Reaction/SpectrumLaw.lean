import SymmetryOrder.Reaction.Spectrum

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Reaction.Spectrum.Path

open Intrinsic Closed

/-!
# A scale law beyond coasting

The volume calibration, generator measurement and strain work
enter as three different tests. A single instant of rest is
insufficient to replace the spatial field equation.
-/

variable {g : ℝ → ℝ} {J : Set ℝ} (P : Path g J) {s t G k : ℝ}

def totalValue (G k : ℝ) := Homogeneous.total G k V 1 P.a P.v

def coefficient (s : ℝ) (hs : s ∈ J) (x l b : ℝ) :=
  V*(3+√(norm2 (P.r s)-2*P.measured s hs x l b))

variable (unit : 8*π*G = 1) (hk : 0 ≤ k)
include unit hk

theorem regionValue (ht : t ∈ J) :
    P.totalValue G k t = 3*V*P.a t*(1+(P.v t)^2) := by
  rw [totalValue,Homogeneous.identity hk (P.size _ ht),unit,div_one,abs_of_pos (by positivity)]

theorem transport (hs : s ∈ J) (ht : t ∈ J) (x l b : ℝ) :
    P.totalValue G k t = P.coefficient s hs x l b*g (P.a t) := by
  rw [P.regionValue unit hk ht,coefficient,P.recover hs ht x l b]
  linear_combination V * P.balance ht

theorem comparison (ht : t ∈ J) :
    P.totalValue G k t = (generator g (P.a t)).mean (P.r t) ∧
    0 < P.totalValue G k t := by
  rw [P.regionValue unit hk ht,(values _ _ _).2.2]
  have v := vol
  have h := P.size _ ht
  refine ⟨?_,by positivity⟩
  linear_combination V * P.balance ht

theorem ratio (hs : s ∈ J) (ht : t ∈ J) :
    P.totalValue G k t / P.totalValue G k s = g (P.a t)/g (P.a s) := by
  have a := (P.comparison unit hk hs).2.ne'
  have b := (P.levels _ hs).1.ne'
  rw [div_eq_div_iff a b,P.transport unit hk hs ht 0 1 0,P.transport unit hk hs hs 0 1 0]
  ring

theorem rigid (hs : s ∈ J) (ht : t ∈ J) (e : P.a s = P.a t) :
    P.totalValue G k t = P.totalValue G k s := by
  rw [P.transport unit hk hs ht 0 1 0,P.transport unit hk hs hs 0 1 0,e]

theorem power (ht : t ∈ J) (d : DifferentiableAt ℝ g (P.a t)) :
    HasDerivAt (P.totalValue G k)
      (-(stress g (P.a t)).mean (P.r t) * (3*V*(P.a t)^2*P.v t)) t := by
  have h := (virtual (P.size _ ht) d (P.r t)).comp t (P.kin t ht)
  rw [mul_assoc, mul_assoc (3*V)] at h
  rw [mul_assoc (3*V)]
  apply h.congr_of_eventuallyEq
  filter_upwards [P.op.mem_nhds ht] with u hu
  rw [Function.comp_apply,(values _ _ _).2.2,
    P.transport unit hk ht hu 0 1 0,coefficient,P.recover ht ht]
  ring

end SymmetryOrder.Reaction.Spectrum.Path
