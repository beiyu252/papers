import SymmetryOrder.Reaction.Flow
import SymmetryOrder.Reaction.Access

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Coherent

/-!
# Short-time flux and a closed coherent propagator

A single differentiable joint amplitude is a substantive input.
Neither invertibility nor a conserved distinguishability is imposed.
The generator need not be independent of the clock.
-/

variable {A : Type*} [CStarAlgebra A]

theorem adjointD {x : ℝ → A} {v : A} {s : ℝ} (e : HasDerivAt x v s) :
    HasDerivAt (fun t => star (x t)) (star v) s :=
  (starL' ℝ).hasFDerivAt.comp_hasDerivAt s e

def step (L : A) (ε : ℝ) := 1+ε • L
def weight (L : A) (ε : ℝ) := star (step L ε) * step L ε

theorem trial (L : A) : HasDerivAt (weight L) (star L+L) 0 := by
  have e : HasDerivAt (step L) L 0 := by
    simpa only [one_smul] using (((hasDerivAt_id' (0:ℝ)).smul_const L).const_add 1)
  simpa only [show step L 0 = 1 by simp [step],star_one,mul_one,one_mul] using (adjointD e).mul e

structure Motion (A : Type*) [CStarAlgebra A] (J : Set ℝ) where
  U : ℝ → A
  L : ℝ → A
  flux : ℝ → A
  initial : ∃ t ∈ J, U t = 1
  region : IsOpen J
  interval : IsPreconnected J
  transfer : ∀ t ∈ J, HasDerivAt U (L t * U t) t
  leakage : ∀ t ∈ J, HasDerivAt (weight (L t)) (-(flux t)) 0

namespace Motion

variable {J : Set ℝ} (F : Motion A J) (h : Flow.closed J F.flux) {s : ℝ}

include h

theorem skew (t : ℝ) (p : t ∈ J) : star (F.L t) = -F.L t := by
  have v := (trial _).unique (F.leakage _ p)
  rw [h _ p,neg_zero] at v
  exact add_eq_zero_iff_eq_neg.mp v

theorem normDeriv (t : ℝ) (p : t ∈ J) :
    HasDerivAt (fun r => star (F.U r)*F.U r) 0 t := by
  have v := (adjointD (F.transfer _ p)).mul (F.transfer _ p)
  simpa only [star_mul,F.skew h _ p,mul_neg,neg_mul,mul_assoc,neg_add_cancel] using v

theorem isometry (p : s ∈ J) : star (F.U s)*F.U s = 1 := by
  obtain ⟨t,q,r⟩ := F.initial
  have w := Flow.steady F.region F.interval (F.normDeriv h) p q
  simpa only [r,star_one,one_mul] using w

end Motion
end SymmetryOrder.Reaction.Coherent
