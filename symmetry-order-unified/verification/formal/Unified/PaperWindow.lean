import Unified.WindowTotals
import Unified.RankProfile
import Unified.IntervalDifferential

/-! Main finite-time statements. Values supplied outside a time
window are never used in the differential equation or in a reading. -/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {J S : Set ℝ} {a b c : ℝ}

theorem T39 [Nonempty I] (lt : a < b) (ct : ContinuousOn A (Icc a b))
    (ode : ∀ t ∈ Ioo a b, HasDerivAt A (L (A t)) t)
    (v : ∀ t ∈ Ioo a b, State (A t))
    (e : ∀ t (ht : t ∈ Ioo a b), entropyRead _ (v t ht) = c) :
    ∃! B, Follows L B ∧ EqOn A B (Icc a b) ∧ (∀ t, Reading (B t) c) ∧ Rigid B := by
  apply (closed_interval ct ode).constant ⟨a,left_mem_Icc.mpr lt.le,b,
    right_mem_Icc.mpr lt.le,lt.ne⟩
  rw [interior_Icc]
  exact fun t ht => ⟨_,e t ht⟩

theorem T39_samples [Nonempty I] (d : Solves L A J) (i : S ⊆ J) (h : Accumulates S)
    (e : ∀ t ∈ S, Reading (A t) c) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  d.from_samples i h e

theorem T39_bounded [Nonempty I] (d : Solves L A J) (i : S ⊆ J)
    (bd : Bornology.IsBounded S) (hi : S.Infinite) (e : ∀ t ∈ S, Reading (A t) c) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  d.bounded i bd hi e

theorem T40 (an : ∀ t, AnalyticAt ℝ A t) {r : ℝ → ℝ} (hr : ∀ t, AnalyticAt ℝ r t)
    (h : ∃ᶠ t in 𝓝[≠] a, Reading (A t) (r t)) :
    (∀ t, Reading (A t) (r t)) ∧ ∀ u w, (A u).rank = (A w).rank :=
  ⟨Contact.profile an hr h,((profile_iff_rank an).mp ⟨r,hr,a,h⟩).2⟩

theorem T40_local (an : ∀ t, AnalyticAt ℝ A t) (v : ∀ t, State (A t)) :
    AnalyticAt ℝ (fun t => entropyRead _ (v t)) a ↔
      ∀ᶠ t in 𝓝 a, (A t).rank = (A a).rank :=
  analytic_iff_rank an v

theorem T41 [Nonempty I] (d : Follows L A) :
    (Rigid A ↔ ∃ r, Accumulates (Fiber A r)) ∧
    (∀ r, Accumulates (Fiber A r) ↔ ∀ t, Reading (A t) r) ∧
    (¬ Rigid A → ∀ r K, IsCompact K → (K ∩ Fiber A r).Finite) :=
  ⟨rigid_iff d,fun _ => accumulation_iff d,fun h r _ k => Contact.finite_hits d h r k⟩

theorem T42 (d : Solves L A J) (hj : b ∈ J) (v : State (A b))
    (i : S ⊆ J) (h : Accumulates S) (e : ∀ t ∈ S, Stationary L (A t)) :
    ∃! B, Follows L B ∧ EqOn A B J ∧ Rigid B :=
  d.drift hj v i h e

theorem T43 (hj : J.OrdConnected) (v : ∀ t ∈ J, State (A t))
    (reg : Relations.Regular A J) : IsoOn A J v ↔ Quiet A J v :=
  differential_iff hj v reg

theorem T43_linear [Nonempty I] (d : Solves L A J) (hj : J.Nontrivial)
    (v : ∀ t ∈ J, State (A t)) :
    (EOn A J v ↔ IsoOn A J v) ∧ (IsoOn A J v ↔ Quiet A J v) ∧
    (EOn A J v → POn A J v) :=
  equivalences d hj v

theorem T44 [Nonempty I] (d : Solves L A J) (i : S ⊆ J) (h : Accumulates S)
    (v : ∀ t ∈ S, State (A t)) {B : ℝ → Mat I} (w : ∀ t ∈ S, State (B t))
    (m : ∀ t ∈ S, MomentMatch (A t) (B t)) {C : WithTop ℝ}
    (e : ∀ t (ht : t ∈ S), relativeBits (w t ht) (white_state I) +
      relativeBits (v t ht) (w t ht) = C) :
    ∃ r : ℝ, C = r ∧ ∃! D, Follows L D ∧ EqOn A D J ∧
      (∀ t, Reading (D t) r) ∧ Rigid D :=
  bits_samples d i h v w m e

end Unified.Paper
