import SymmetryOrder.Reaction.RegularMotion

noncomputable section

open Set Real

namespace SymmetryOrder.Reaction.Spectrum.Radius

/-!
# Equal pasts and a strict separation at every later event

A radius trajectory for a fixed sector is unique. Distinct sectors
can pass through one and the same visible record.
-/

variable {J : Set ℝ} {j : Bool} (P : Radius j J) {t : ℝ}

theorem past (ht : t ∈ J) (h : t ≤ 0) : P.a t = 1+t/2 := by
  rcases h.eq_or_lt with e|e
  · rw [e,P.start]
    ring
  have w := P.interval.ordConnected.out ht P.zero
  obtain ⟨x,hx,q⟩ := exists_hasDerivAt_eq_slope _ (fun x => speed j (P.a x)) e
    (P.smooth.continuousOn.mono w) (fun _ h => P.move _ (w (Ioo_subset_Icc_self h)))
  have r := P.ordered (w (Ioo_subset_Icc_self hx)) P.zero hx.2
  rw [P.start] at r
  rw [(prior j r.le).2.1,P.start] at q
  have v := (eq_div_iff (sub_ne_zero.mpr e.ne')).mp q
  linarith

theorem later (Q : Radius true J) (ht : t ∈ J) (h : 0 < t) : Q.a t < 1+t/2 := by
  have w := Q.interval.ordConnected.out Q.zero ht
  obtain ⟨x,hx,q⟩ := exists_hasDerivAt_eq_slope _ (fun x => speed true (Q.a x)) h
    (Q.smooth.continuousOn.mono w) (fun _ b => Q.move _ (w (Ioo_subset_Icc_self b)))
  have r := Q.ordered Q.zero (w (Ioo_subset_Icc_self hx)) hx.1
  rw [Q.start] at r
  have p := (strict r).1
  rw [q,Q.start,sub_zero] at p
  linarith [(div_lt_iff₀ h).mp p]

def base (t : ℝ) := 1+t/2

def companion (Q : Radius true J) : Radius false J where
  a := base
  op := Q.op
  interval := Q.interval
  zero := Q.zero
  start := by norm_num [base]
  size t ht := by
    rcases le_or_gt t 0 with h|h
    · rw [base,← Q.past ht h]
      exact Q.size t ht
    · unfold base
      positivity
  move t _ := by
    unfold base
    simpa [speed,cut] using ((hasDerivAt_id' t).div_const 2).const_add 1

theorem paired : ∃ r > (0:ℝ),
    ∃ P : Radius true (Ioo (-r) r), ∃ Q : Radius false (Ioo (-r) r),
      ∀ t ∈ Ioo (-r) r, (t ≤ 0 → P.a t = Q.a t) ∧ (0 < t → P.a t < Q.a t) := by
  obtain ⟨r,h,⟨Q⟩⟩ := exist true
  exact ⟨r,h,Q,Q.companion,fun _ ht => ⟨Q.past ht,Q.later ht⟩⟩

end SymmetryOrder.Reaction.Spectrum.Radius
