import SymmetryOrder.Reaction.Signals

noncomputable section

open Real Set
open scoped ContDiff

namespace SymmetryOrder.Reaction.Spectrum.Radius

open Closed

/-!
# A well-posed pair with the same visible past

This bundles the exact field equation, stress tests, equality of
the entire observed past, impossibility of predicting the next
total, and the two optimized sector contrasts. The same block
observable is used on both histories.
-/

variable {J : Set ℝ} {j : Bool} (P : Radius j J) {t : ℝ}

def realized (t : ℝ) :=
  let a := P.a t
  let ρ := (P.prepared t).ev (T a)
  let p := (P.prepared t).ev (W a)
  atJet a (speed j a) (P.acceleration t) = Directional.Berger.diagonal ρ p p ∧
    0 < ρ ∧ -ρ/3 ≤ p ∧ p < 0 ∧
    ρ^2 < (P.prepared t).ev (T a*T a) ∧ deriv P.live t ≠ 0

theorem coupled (ht : t ∈ J) : P.realized t := by
  obtain ⟨a,b,c,d,e⟩ := P.active ht
  have s := block j (P.pure t).le (fun i => density (curve i) (P.a t))
  have w := block j (P.pure t).le (fun i => stress (curve i) (P.a t))
  unfold realized
  dsimp only [prepared,T,W]
  rw [s.1,w.1,s.2]
  refine ⟨P.field ht,a,b,c,?_,e⟩
  change ((P.probe t).mean (P.live t))^2 < (P.probe t).raw (P.live t) 0
  rw [Meter.split,sub_zero]
  exact lt_add_of_pos_right _ d

theorem levels (ht : t ∈ J) {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k) :
    P.path.totalValue G k t = (P.prepared t).ev (H (P.a t)) :=
  (P.path.comparison g hk ht).1.trans
    (block j (P.pure t).le (fun i => generator (curve i) (P.a t))).1.symm

theorem deterministic (Q : Radius j J) {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k)
    (ht : t ∈ J) :
    frame P t = frame Q t ∧ P.path.totalValue G k t = Q.path.totalValue G k t := by
  have e : P.angle t = Q.angle t := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [freq,freq,P.unique Q (P.interval.ordConnected.uIcc_subset P.zero ht hx)]
  rw [P.calibrated ht g hk,Q.calibrated ht g hk]
  unfold frame live probe force
  rw [P.unique Q ht,e]
  exact ⟨rfl,rfl⟩

theorem counterexample {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k) (x l b : ℝ) :
    ∃ J : Set ℝ, ∃ U : Radius true J,
      (∀ t ∈ J, U.realized t ∧ U.companion.realized t) ∧
      (∀ t ∈ Iic 0 ∩ J, frame U t = frame U.companion t) ∧
      (∀ n : ℕ, EqOn (iteratedDeriv n U.a)
        (iteratedDeriv n U.companion.a) (Iic 0 ∩ J)) ∧
      (∀ t ∈ J, 0 < t → U.path.totalValue G k t < U.companion.path.totalValue G k t) ∧
      (∃ t ∈ J, 0 < t) ∧
      ∀ t, ∀ ht : t ∈ J,
        U.path.measured t ht x l b = 7/32 ∧
        U.companion.path.measured t ht x l b = 7/32 ∧
        total (U.allTrial t) (U.channel t ht) x l b = 1/2 ∧
        total (U.limitTrial t) (U.channel t ht) x l b = if t ≤ 0 then 0 else 1/2 := by
  obtain ⟨r,h,⟨U⟩⟩ := exist true
  exact ⟨_,U,fun _ ht => ⟨U.coupled ht,U.companion.coupled ht⟩,
    fun _ ht => U.agreement ht.2 ht.1,fun n => (U.equal_jets n).1,
    fun _ ht ht' => U.energy_gap g hk ht ht',
    ⟨r/2,⟨by linarith,by linarith⟩,by linarith⟩,
    fun _ ht => U.contrasts ht x l b⟩

end SymmetryOrder.Reaction.Spectrum.Radius
