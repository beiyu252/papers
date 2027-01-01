import Unified.PaperCosmos
import Unified.PaperSignal

/-!
## 从制备到无限模模型 · From preparations to the infinite-mode model (§§36–45)

在 verification/formal 完成构建后运行。
After building, run from verification/formal.

    lake env lean -DwarningAsError=true ../CosmosCheck.lean

先检验一个先验的全态守恒与制备条件等价，及单射不足。
再用同一个无限维见证同时核对不可实现性、闭包守恒和精确界。
Check one-prior conservation for all inputs and failure of injectivity
to imply it. Then use a single infinite-dimensional witness for the
obstruction, conservation on the generated algebra and explicit bounds.
-/

noncomputable section
namespace CosmosCheck
open Set Unified
open scoped ENNReal

section
open Prehistory SymmetryOrderLaw
open scoped Matrix.Norms.Operator ComplexOrder

theorem half_prior {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
    (F : Mat I →L[ℂ] Mat I) (step : MapsTo F (states I) (states I)) :
    (∃ K ⊆ states I, Submodule.span ℂ K = ⊤ ∧ K ⊆ closure (F '' K)) ↔
      Law F (fun p => gain p (1/2)) := by
  have q := Paper.T71 step (show (1/2:ℝ) ∈ Ioo 0 1 by constructor <;> norm_num)
  exact (Paper.D8 F).1.symm.trans (q.1.symm.trans q.2.2.2.2.1)

theorem injective_loss :
    MapsTo noise (states _) (states _) ∧ Function.Injective noise ∧ noise 1 = 1 ∧
    ¬ Law noise (fun p => gain p (1/2)) := by
  refine ⟨noise_legal,noise_injective,noise_unit,fun h => ?_⟩
  have q := Paper.T71 noise_legal (show (1/2:ℝ) ∈ Ioo 0 1 by constructor <;> norm_num)
  exact Paper.T72_panels.2 (q.2.2.2.2.1.mpr h)

end

open Slab Radiation Torus Coherent FLRW Cosmos Amplify

theorem radiation_test :
    ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
      (F : Modes freq) (G : Family width H),
      let W := readout F G
      let ω := vector (G.ket 0) (ket_norm G 0)
      let σ := vector (G.ket (position width (ray 0))) (ket_norm G _)
      let E := quantum ω (three_quarters ω σ)
      let M := fun t => generated (complexSector W t)
      ¬FiniteDimensional ℂ H ∧
      (∀ (t : ℝ) (x : Phase ModeIndex) (v : H), Continuous fun r : ℝ => W t (r • x) v) ∧
      OnSolutions (reciprocal scale) (stiffness scale freq 0) 0 (2*Real.pi) W ∧
      (¬∃ U : H ≃ₗᵢ[ℂ] H, ∀ v x, W (2*Real.pi) x (U v) = U (W 0 x v)) ∧
      ∀ t ∈ Icc 0 (2*Real.pi),
        CCR (W t) ∧ EqOn (profile E (M t)) (profile E (M 0)) (Ioo 0 1) ∧
        (∀ ν, total E (M t) ν = total E (M 0) ν) ∧
        kosaki E (M t) = kosaki E (M 0) ∧
        (∀ s ∈ Ioo (0:ℝ) 1, s*(1-s)*(Real.exp (-1)/4) ≤ profile E (M t) s ∧
          profile E (M t) s ≤ s/(3+s)) ∧
        ENNReal.ofReal (Real.exp (-1)/8) ≤ kosaki E (M t) ∧
        kosaki E (M t) ≤ ENNReal.ofReal (Real.log (4/3)) := by
  obtain ⟨H,n,h,c,F,G,D,B,dim,reg⟩ := Paper.T96
  refine ⟨H,n,h,c,F,G,dim,reg,D.1,D.2.1,?_⟩
  intro t ht
  obtain ⟨p,q,k,_⟩ := B t ht
  exact ⟨(D.2.2 t ht).1,p,q,k,(Paper.T97 F G t ht).2⟩

#print axioms half_prior
#print axioms injective_loss
#print axioms radiation_test
end CosmosCheck
