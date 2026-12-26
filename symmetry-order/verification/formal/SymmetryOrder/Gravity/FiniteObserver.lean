import SymmetryOrder.Gravity.LocalData
import Mathlib.Topology.Baire.CompleteMetrizable

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Proposition 6: no universal finite-region approximation

Baire's theorem on binary sequences replaces the repeated-prefix
construction. The radius is allowed to depend on both the input and the
step. Correctness is needed only on the compact-source subfamily.
-/

namespace Shell.Stream

def Local (A : Bits → ℕ → ℝ) : Prop :=
  ∀ e i, ∃ r : ℝ, 0 < r ∧ ∀ d, Same e d r → A d i = A e i

def Correct (A : Bits → ℕ → ℝ) : Prop :=
  ∀ e M, Standard e M → Tendsto (A e) atTop (𝓝 M)

lemma near_prefix (e : Bits) (n : ℕ) : ∀ᶠ d in 𝓝 e, Prefix e d n := by
  have h : ∀ᶠ d in 𝓝 e, ∀ j ∈ Finset.range n, d j = e j := by
    apply (eventually_all_finset _).mpr
    intro j _
    exact ((continuous_apply j).continuousAt (x := e)).preimage_mem_nhds
      ((isOpen_discrete {e j}).mem_nhds rfl)
  exact h.mono (fun _ hd i hi => (hd i (Finset.mem_range.mpr hi)).symm)

lemma approach (e : Bits) (k : ℕ) : Tendsto (fun n => stop e n k) atTop (𝓝 e) := by
  apply tendsto_pi_nhds.mpr
  intro j
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop j] with n hn using (if_pos hn).symm

variable {A : Bits → ℕ → ℝ}

/-- The kth open condition asks for one later output larger than k. -/
def high (A : Bits → ℕ → ℝ) (k : ℕ) := {e | ∃ j : ℕ, k < j ∧ (k:ℝ) < A e j}

theorem high_open (hl : Local A) (k : ℕ) : IsOpen (high A k) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro e ⟨j,hj,he⟩
  obtain ⟨r,_,hr⟩ := hl e j
  obtain ⟨n,hn⟩ := ((family e).infty.eventually (eventually_ge_atTop r)).exists
  refine (near_prefix e n).mono ?_
  intro d hd
  have hs : Same e d r := fun x hx => same_inside hd x ⟨hx.1,hx.2.trans_le hn⟩
  exact ⟨j,hj,(hr d hs).symm ▸ he⟩

theorem high_dense (hc : Correct A) (k : ℕ) : Dense (high A k) := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨e,he⟩
  obtain ⟨n,hn⟩ := ((approach e (16*k)).eventually (hU.mem_nhds he)).exists
  obtain ⟨hs,hm⟩ := continuation e n (16*k)
  have h : (k:ℝ) < value (stop e n (16*k)) (n+16*k) := by
    push_cast at hm
    linarith
  obtain ⟨j,hj,hh⟩ := ((eventually_gt_atTop k).and ((hc _ _ hs).eventually (lt_mem_nhds h))).exists
  exact ⟨stop e n (16*k),hn,j,hj,hh⟩

private theorem baire (X : Type*) [t : TopologicalSpace X]
    [TopologicalSpace.IsCompletelyMetrizableSpace X] : BaireSpace X := by
  obtain ⟨m,h,hm⟩ := TopologicalSpace.IsCompletelyMetrizableSpace.complete (X := X)
  subst t
  exact BaireSpace.of_pseudoEMetricSpace_completeSpace

theorem diagonal (hl : Local A) (hc : Correct A) :
    ∃ e, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (A e ∘ φ) atTop atTop := by
  letI := baire Bits
  obtain ⟨e,he⟩ := (dense_iInter_of_isOpen (high_open hl) (high_dense hc)).nonempty
  have h (k : ℕ) : ∃ j : ℕ, k < j ∧ (k:ℝ) < A e j := mem_iInter.mp he k
  choose u hu hv using h
  have ht : Tendsto u atTop atTop := tendsto_atTop_mono (fun k => (hu k).le) tendsto_id
  obtain ⟨φ,hφ,hi⟩ := strictMono_subseq_of_tendsto_atTop ht
  have hh : Tendsto (A e ∘ u) atTop atTop :=
    tendsto_atTop_mono (fun k => (hv k).le) (tendsto_natCast_atTop_atTop (R := ℝ))
  exact ⟨e,u ∘ φ,hi,hh.comp hφ.tendsto_atTop⟩

/-- Smoothness, finite information, and output divergence are witnessed
by one and the same solution. -/
theorem finite_observer (hl : Local A) (hc : Correct A) :
    ∃ e, ContDiff ℝ smooth (family e).f ∧
      logIntegral (C e).DS ≠ ∞ ∧ logIntegral (C e).DO ≠ ∞ ∧
      ContinuousOn (C e).u (Ici 0) ∧
      (∀ x > 0, 0 ≤ (C e).rho x ∧ 0 ≤ (C e).tangentialPressure x ∧
        |(C e).tangentialPressure x| ≤ (C e).rho x) ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (A e ∘ φ) atTop atTop := by
  obtain ⟨e,h⟩ := diagonal hl hc
  exact ⟨e,(family e).regular,(information e).1,(information e).2,
    (family e).regular_center,fun _ hx => (C e).dominant_energy hx,h⟩

end Shell.Stream

end SymmetryOrder.Radial

end
