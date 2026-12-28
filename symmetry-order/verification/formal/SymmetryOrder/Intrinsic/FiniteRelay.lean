import SymmetryOrder.Intrinsic.FinitePorts
import SymmetryOrder.Intrinsic.OneStandard

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Exchange.Dilation

open Prediction Rate Directional Operator
open Directional.Axes (Six)

/-!
# A finite polynomial at each stage of the outgoing-port test

Only a single self-adjoint observable, with opposite offsets,
is used for a site at any one stage. The correction is scalar.
The individual fields can be noncommuting.
-/

variable {I E Z X Y : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    (P : Dilation I E Z) (h : Tests P.K) (p q ω : State (Op E))

def finiteRead (G k i M L : ℝ) (D : Op E) (F : Six (selfAdjoint (Op E))) (n : ℕ) :=
  (P.readout p q ω h i (Operator.polynomial D F k M L n) - Series.margin 1 n)/(8*π*G)

variable {G k i : ℝ} (hg : 0 < G) (hk : 0 ≤ k) (hi : 0 < i)
    (law : ∀ H c, gain (P.apparatus p q) H c = i)

include hg hk hi law

theorem finite_error (D : Op E) (F : Six (selfAdjoint (Op E))) {M L : ℝ}
    (b : controlled k M L F) (n : ℕ) :
    localMass ω D G k F - P.finiteRead h p q ω G k i M L D F n ∈
      Icc 0 ((Series.margin L n * weight ω D + 2 * Series.margin 1 n)/(8*π*G)) := by
  let idE : Op E →⋆ₐ[ℝ] Op E := StarAlgHom.id ℝ (Op E)
  have a : accurate idE D F k M L (Operator.polynomial D F k M L) := by
    intro m
    change ‖(Operator.polynomial D F k M L m:Op E) - _‖ ≤ _
    rw [sub_self,norm_zero]
    unfold Series.margin
    positivity
  have t := certificate idE ω (P.apparatus p q) D hk F hg hi law b.2.1
    (ceiling F hk b) (budget_split idE D F hk b a) n
  rw [actual,transfer _ _ hi law] at t
  rw [finiteRead,P.decoded h p q ω hi law]
  exact t

variable [MeasurableSpace X] [MeasurableSpace Y] (D : X → Op E)
    (F : X → Six (selfAdjoint (Op E))) (M L : X → ℝ)
    {μ : Measure X} {ν : Measure Y} {u : Y → X} {d : Register Y}

def stream (G k i : ℝ) (n : ℕ) (x : X) :=
  ENNReal.ofReal (P.finiteRead h p q ω G k i (M x) (L x) (D x) (F x) n)

theorem finite_total (b : ∀ x, controlled k (M x) (L x) (F x))
    (m : ∀ n, Measurable (P.stream h p q ω D F M L G k i n))
    (hu : Measurable u) (v : covers ν u μ) (hd : Cells ν d) :
    Tendsto (fun n => d (P.stream h p q ω D F M L G k i n ∘ u)) atTop
      (𝓝 (quantumTotal ω D F μ G k)) := by
  refine lower_limit m ?_ ?_ hu v hd
  · intro n x
    exact ENNReal.ofReal_le_ofReal (sub_nonneg.mp (P.finite_error h p q ω hg hk hi law
      (D x) (F x) (b x) n).1)
  intro x
  apply ENNReal.tendsto_ofReal
  have t := (((Series.vanishes (L x)).mul_const (weight ω (D x))).add
    ((Series.vanishes 1).const_mul 2)).div_const (8*π*G)
  rw [zero_mul,mul_zero,add_zero,zero_div] at t
  have a := P.finite_error h p q ω hg hk hi law (D x) (F x) (b x)
  have e := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds t
    (fun n => (a n).1) (fun n => (a n).2)
  simpa only [sub_zero,sub_sub_cancel] using (tendsto_const_nhds
    (x := localMass ω (D x) G k (F x))).sub e

end SymmetryOrder.Intrinsic.Exchange.Dilation
