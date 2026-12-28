import SymmetryOrder.Reaction.Allowed
import SymmetryOrder.Reaction.Sensitivity

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Spectrum.Radius

open Closed Rate

/-!
# The three contrasts in one experiment

The mirror comparison, the comparison between occupied sectors
and its observable restriction are three different tasks. They
use the same apparatus and the very same spacetime readings.
-/

variable {J : Set ℝ} (P : Radius true J) {t : ℝ}

def channel (t : ℝ) (ht : t ∈ J) := P.path.sample t ht

def allTrial (t : ℝ) := observe (P.companion.prepared t) (P.prepared t)

theorem contrasts (ht : t ∈ J) (x l b : ℝ) :
    P.path.measured t ht x l b = 7/32 ∧
    P.companion.path.measured t ht x l b = 7/32 ∧
    total (P.allTrial t) (P.channel t ht) x l b = 1/2 ∧
    total (P.limitTrial t) (P.channel t ht) x l b = if t ≤ 0 then 0 else 1/2 := by
  refine ⟨P.measured ht x l b,P.companion.measured ht x l b,?_,?_⟩
  · rw [sum]
    exact P.flag_read t
  · rw [sum]
    split
    · exact P.indistinct ht ‹_›
    · exact P.distinct ht (lt_of_not_ge ‹_›)

theorem no_future_reader {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k)
    (ht : t ∈ J) (h : 0 < t) :
    ¬ ∃ estimate : (↥(Iic (0:ℝ) ∩ J) → Frame) → ℝ,
      estimate (fun u => frame P u) = P.path.totalValue G k t ∧
      estimate (fun u => frame P.companion u) = P.companion.path.totalValue G k t := by
  rintro ⟨f,x,y⟩
  have e : (fun u : ↥(Iic (0:ℝ) ∩ J) => frame P u) = fun u : ↥(Iic (0:ℝ) ∩ J) => frame P.companion u := by
    funext u
    exact P.agreement u.property.2 u.property.1
  exact (P.energy_gap g hk ht h).ne (x.symm.trans ((congrArg f e).trans y))

theorem coefficient_fails {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k)
    (ht : t ∈ J) (h : 0 < t) :
    P.path.totalValue G k t / P.a t < P.companion.path.totalValue G k t / P.companion.a t ∧
    P.path.totalValue G k 0 / P.a 0 = P.companion.path.totalValue G k 0 / P.companion.a 0 := by
  have q : ∀ a, curve false a = a := by intro a; simp [curve,cut]
  have s := P.ordered P.zero ht h
  rw [P.start] at s
  have v := vol
  constructor
  · rw [P.calibrated ht g hk,P.companion.calibrated ht g hk,q]
    have d := (P.companion.size _ ht).ne'
    have a := P.size _ ht
    rw [show V*P.companion.a t*(15/4)/P.companion.a t = V*(15/4) by field_simp]
    rw [div_lt_iff₀ a]
    convert mul_lt_mul_of_pos_left (strict s).2 (show 0 < V*(15/4) by positivity) using 1
    ring
  · rw [P.calibrated P.zero g hk,P.companion.calibrated P.zero g hk,
      P.start,P.companion.start,(prior_values le_rfl _).1,q]

end SymmetryOrder.Reaction.Spectrum.Radius
