import SymmetryOrder.Intrinsic.Environment
import SymmetryOrder.Intrinsic.QuantumFull
import Mathlib.Analysis.InnerProductSpace.StarOrder

noncomputable section

open Set Finset Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Exchange.Packet

open Prediction Rate
open Directional.Axes (Six)
open Operator

/-!
# Calibrated probes on a quantum output with no environment record

Each self-adjoint test is implemented by a single estimator on the
system. It does not use the history state ω. In particular the
weight and every successive polynomial test can be measured there.
-/

variable {E I : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [Fintype I] (P : Packet I (Op E)) (h : P.Silent)
    (p q ω : State (Op E))

def test (p q : State (Op E)) := observe (P.output p) (P.output q)

def implement (h : P.Silent) (x : selfAdjoint (Op E)) :=
  (P.moments (P.gram.mp h) x).choose

theorem transmitted (x : selfAdjoint (Op E)) :
    (P.output ω).ev (P.implement h x) = ω.ev x ∧
    (P.output ω).ev ((P.implement h x:Op E)*P.implement h x) = ω.ev ((x:Op E)*x) :=
  let a := (P.moments (P.gram.mp h) x).choose_spec
  ⟨congrArg ω.ev a.1,congrArg ω.ev a.2⟩

def meter (h : P.Silent) (i : ℝ) (x : selfAdjoint (Op E)) :=
  averagePort (P.output ω) (P.test p q) i (P.implement h x)

variable {i G k : ℝ} (hi : 0 < i) (law : ∀ H c, gain (P.test p q) H c = i)
include hi law

theorem readout (x : selfAdjoint (Op E)) : P.meter p q ω h i x = ω.ev x := by
  rw [meter,transfer _ _ hi law]
  exact (P.transmitted h ω x).1

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (D : X → Op E) (F : X → Six (selfAdjoint (Op E))) (L : X → ℝ)

def wire (h : P.Silent) (G i : ℝ) (hk : 0 ≤ k) (n : ℕ) (x : X) :=
  ENNReal.ofReal ((P.meter p q ω h i (wrap (D x) (tap hk (F x) (L x) n)) -
    k*P.meter p q ω h i ⟨star (D x)*D x,IsSelfAdjoint.star_mul_self _⟩)/(8*π*G))

omit [MeasurableSpace X] in
theorem wire_eq (G : ℝ) (hk : 0 ≤ k) :
    P.wire p q ω D F L h G i hk = wireAt ω (P.test p q) D F L G i hk := by
  funext n x
  rw [wire,wireAt,P.readout h p q ω hi law,P.readout h p q ω hi law,
    display,transfer _ _ hi law]
  rfl

theorem integrates (hg : 0 < G) (hk : 0 ≤ k) (hl : ∀ x, 0 < L x)
    (b : ∀ x, ‖Operator.load k (F x)‖ ≤ L x^2)
    (m : ∀ n, Measurable (P.wire p q ω D F L h G i hk n))
    {μ : Measure X} {ν : Measure Y} {u : Y → X} (hu : Measurable u) (v : covers ν u μ)
    {d : Register Y} (hd : Cells ν d) :
    (⨆ n, d (P.wire p q ω D F L h G i hk n ∘ u)) = quantumTotal ω D F μ G k := by
  rw [P.wire_eq h p q ω hi law] at m ⊢
  exact integrate ω _ hg hk hi law D F L hl b m hu v hd

end SymmetryOrder.Intrinsic.Exchange.Packet
