import Unified.PencilMeasure
import Unified.FieldCuts
import Unified.SpectralEntropy

/-! A scalar spectral experiment for arbitrary algebraic inputs. This proves
existence without a modular operator, trace, predual or preferred Hilbert space. -/
noncomputable section
namespace Unified.Pencil
open Set Filter Topology MeasureTheory Cosmos Divergence
open scoped ENNReal

structure Represents (μ : Measure Axis) (b : ℝ → ℝ) : Prop where
  finite : IsFiniteMeasure μ
  first : ∫ s : Axis, (s:ℝ) ∂μ = 1
  second : ∫ s, complement s ∂μ = 1
  test : ∀ t ∈ Ioo (0:ℝ) 1, b t = ∫ s, value t s ∂μ

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) (S : Submodule ℝ A)

theorem representation (unit : (1:A) ∈ S) :
    ∃ μ : Measure Axis, Represents μ (bayes (quantum ω η) S) := by
  classical
  obtain ⟨F,hF⟩ := cut_limit ω η S unit
  let U := Ultrafilter.of (atTop : Filter (Finset S))
  obtain ⟨μ,fin,hμ⟩ := weak_limit F U
  refine ⟨μ,fin,?_,?_,fun t ht => ?_⟩
  · refine tendsto_nhds_unique (hμ _ continuous_subtype_val) ?_
    simpa only [Packet.eval,Packet.first] using
      (tendsto_const_nhds (x := (1:ℝ)) (f := (U : Filter (Finset S))))
  · refine tendsto_nhds_unique (hμ complement (continuous_const.sub continuous_subtype_val)) ?_
    simpa only [Packet.eval,Packet.second] using
      (tendsto_const_nhds (x := (1:ℝ)) (f := (U : Filter (Finset S))))
  · exact tendsto_nhds_unique ((hF t ht).mono_left (Ultrafilter.of_le _))
      (hμ _ (continuous_value ht))

variable {μ : Measure Axis} {b : ℝ → ℝ}

def Represents.pair (h : Represents μ b) : Pair μ :=
  letI := h.finite
  { p := fun s => s
    q := complement
    mp := measurable_subtype_coe
    mq := measurable_const.sub measurable_subtype_coe
    np := fun s => s.property.1
    nq := nonneg
    ip := continuous_subtype_val.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    iq := (continuous_const.sub continuous_subtype_val).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
    onep := h.first
    oneq := h.second }

theorem equivalent_risk (h : Represents μ b) :
    EqOn b (bayes (costs h.pair) (rules Axis)) (Ioo 0 1) := by
  intro t ht
  rw [h.test t ht,bayes_formula h.pair ht]
  rfl

omit [StarModule ℝ A] in
theorem equivalent_curve (h : Represents μ (bayes (quantum ω η) S)) :
    EqOn (profile (quantum ω η) S) (profile (costs h.pair) (rules Axis)) (Ioo 0 1) := by
  intro t ht
  rw [profile,profile,equivalent_risk h ht]

theorem arbitrary_spectrum (unit : (1:A) ∈ S)
    (h : Represents μ (bayes (quantum ω η) S)) :
    (∀ t ∈ Ioo (0:ℝ) 1, profile (quantum ω η) S t / t =
      ∫ s, densityKernel s (complement s) t ∂μ) ∧
    kosaki (quantum ω η) S = ∫⁻ s, divergenceTerm s (complement s) ∂μ := by
  letI := h.finite
  have eq := equivalent_curve ω η S h
  constructor
  · intro t ht
    rw [eq ht,kernel_profile h.pair ht]
    rfl
  · rw [kosaki_identity (normalized ω η (scalar_mem S unit)),total_congr eq,
      ← kosaki_identity (constants h.pair),spectral_entropy]
    rfl

end Unified.Pencil
