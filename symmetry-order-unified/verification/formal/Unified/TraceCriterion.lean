import Unified.SpectralContact
import Unified.WindowEquivalence

/-! A local criterion expressed using traces, independent of the
motion of eigenspaces. On an open interval all hypotheses are intrinsic. -/
noncomputable section
namespace Unified.SpectralTest

open Set Filter Topology SymmetryOrderLaw Contact Germs
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {a c : ℝ} {J : Set ℝ}
  {p : ℝ → I → ℝ} {f : I → ℝ → ℝ}

open IntermediateField

variable {B : IntermediateField ℂ (G a)}
open Window Matrix

variable [DecidableEq I] {A : ℝ → Mat I}

def tracePower (A : ℝ → Mat I) (k : ℕ) (t : ℝ) := ((A t)^k).trace.re

def TraceTest (A : ℝ → Mat I) (J : Set ℝ) (a : ℝ) (B : IntermediateField ℂ (G a)) : Prop :=
  (∀ k : ℕ, 1 ≤ k → k ≤ Fintype.card I → AnalyticOnNhd ℝ (tracePower A k) J) ∧
    ∀ k : ℕ, 2 ≤ k → k ≤ Fintype.card I →
      ∃ h : AnalyticAt ℝ (tracePower A k) a,
        IsAlgebraic B (realGerm h)

theorem test_of_iso (oj : IsOpen J) (ha : a ∈ J) (v : ∀ t ∈ J, State (A t))
    (iso : IsoOn A J v) : TraceTest A J a B := by
  have eq (k : ℕ) (t : ℝ) (ht : t ∈ J) : tracePower A k t = tracePower A k a := by
    rw [tracePower,tracePower,trace_moment (v t ht).1.1,trace_moment (v a ha).1.1]
    exact powers_of_multiplicity _ _ (iso t ht a ha) _
  have e (k) (t) (ht : t ∈ J) : tracePower A k =ᶠ[𝓝 t] fun _ => tracePower A k a :=
    Filter.eventuallyEq_of_mem (oj.mem_nhds ht) fun _ h => eq k _ h
  have an (k) : AnalyticOnNhd ℝ (tracePower A k) J :=
    fun t ht => analyticAt_const.congr (e k t ht).symm
  exact ⟨fun k _ _ => an k,fun k _ _ =>
    ⟨an k a ha,constant_value (an k a ha) (e k a ha) _⟩⟩

theorem data {x : ℝ} {B : IntermediateField ℂ (G x)} (oj : IsOpen J) (hx : x ∈ J) (test : TraceTest A J x B)
    (rel : ∀ t ∈ J, ∀ k, moment p k t = tracePower A k t) :
    Moments p J ∧ AlgebraicAtPoint p x B := by
  obtain ⟨m,h⟩ := test
  have e (u) (hu : u ∈ J) (k) : moment p k =ᶠ[𝓝 u] tracePower A k :=
    Filter.eventuallyEq_of_mem (oj.mem_nhds hu) fun _ t => rel _ t _
  refine ⟨fun k l r t ht => (m k l r t ht).congr (e t ht k).symm,?_⟩
  intro k l r
  obtain ⟨b,hb⟩ := h k l r
  let v := b.congr (e x hx k).symm
  have he : realGerm v = realGerm b := by
    apply (rep_iff (Germs.value v) (Germs.value b)).mpr
    exact ((e x hx k).filter_mono nhdsWithin_le_nhds).mono fun _ ht => congrArg Complex.ofReal ht
  exact ⟨v,he.symm ▸ hb⟩

theorem hit_of_reading {u : ℝ} (h : (A u).IsHermitian) (e : p u = h.eigenvalues)
    (r : Reading (A u) c) : Hit p (natural I c) u := by
  unfold Hit moment
  rw [e]
  exact ⟨r.choose.1.eigenvalues_nonneg,by rw [← trace_moment h,pow_one]; exact r.choose.2,
    (read_iff r.choose _).mp r⟩

end Unified.SpectralTest
