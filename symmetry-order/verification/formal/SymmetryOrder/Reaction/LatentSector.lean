import SymmetryOrder.Reaction.ActiveSphere

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Reaction.Spectrum.Radius

open Closed

/-!
# A regular closed system with a latent conserved sector

The visible laboratory reads the scale, expansion, all active
spin components, phase, energy and stress operators on that spin.
A direct measurement of the separate control bit is not in this list.
-/

variable {J : Set ℝ} (P : Radius true J) {t : ℝ}

abbrev Frame := ℝ × ℝ × ℝ × Tri × Meter × Meter × Meter

def frame {j : Bool} (Q : Radius j J) (t : ℝ) : Frame :=
  (Q.a t,speed j (Q.a t),Q.angle t,Q.live t,
    generator (curve j) (Q.a t),Q.probe t,Q.force t)

theorem common (ht : t ∈ J) (h : t ≤ 0) :
    P.a t = P.companion.a t ∧ P.a t ≤ 1 ∧
    curve true (P.a t) = curve false (P.companion.a t) ∧
    deriv (curve true) (P.a t) = deriv (curve false) (P.companion.a t) := by
  have b : P.a t = P.companion.a t := P.past ht h
  have d : P.a t ≤ 1 := by rw [P.past ht h]; linarith
  have u := prior true d
  have v := prior false d
  refine ⟨b,d,?_,?_⟩
  · rw [← b,u.2.2.1,v.2.2.1]
  · rw [← b,formula,formula,u.1,v.1,u.2.2.2,v.2.2.2]

theorem angles (ht : t ∈ J) (h : t ≤ 0) : P.angle t = P.companion.angle t := by
  apply intervalIntegral.integral_congr
  intro x hx
  have q := P.interval.ordConnected.uIcc_subset P.zero ht hx
  rw [uIcc_of_ge h] at hx
  rw [freq,freq,(P.common q hx.2).2.2.1]

theorem agreement (ht : t ∈ J) (h : t ≤ 0) :
    frame P t = frame P.companion t := by
  obtain ⟨b,w,c,d⟩ := P.common ht h
  have e := P.angles ht h
  have m : speed true (P.a t) = speed false (P.companion.a t) := by
    rw [← b,(prior true w).2.1,(prior false w).2.1]
  unfold frame live probe force generator density stress
  rw [m,e,c,d,b]

theorem energy_gap {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k)
    (ht : t ∈ J) (h : 0 < t) :
    P.path.totalValue G k t < P.companion.path.totalValue G k t := by
  have w := P.ordered P.zero ht h
  rw [P.start] at w
  have v := vol
  rw [P.calibrated ht g hk,P.companion.calibrated ht g hk]
  have e : curve false (P.companion.a t) = P.companion.a t := by simp [curve,cut]
  rw [e]
  exact mul_lt_mul_of_pos_right
    (mul_lt_mul_of_pos_left ((strict w).2.trans (P.later ht h)) v) (by norm_num)

theorem separates (ht : t ∈ J) (h : 0 < t) :
    frame P t ≠ frame P.companion t := by
  intro e
  exact (P.later ht h).ne (congrArg Prod.fst e)

end SymmetryOrder.Reaction.Spectrum.Radius
