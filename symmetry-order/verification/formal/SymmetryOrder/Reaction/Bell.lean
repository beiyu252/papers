import SymmetryOrder.Reaction.PairState
import SymmetryOrder.Reaction.Six

noncomputable section

namespace SymmetryOrder.Reaction.Kick

open Matrix Prediction Rate Joint

/-!
# Perfect full contrast despite two blind marginals
-/

def initial := observe (before false) (before true)
def final := observe (after false) (after true)
def X : selfAdjoint A := ⟨op flipD,hermitian undoD⟩

theorem complete : initial.I = 1/2 ∧ final.I = 1/2 := by
  have k : initial.trial.gain X = 1 := by
    let M := op flipD
    change 2*(((before false).ev M-(before true).ev M)/2) -
      ((before false).ev (M*M)+(before true).ev (M*M))/2 = _
    unfold M
    rw [(global _).1,(global _).1,involution undoD,(before _).unit,(before _).unit]
    norm_num [relative]
  have w := initial.trial.universal X
  have e : initial.I = 1/2 := by
    refine le_antisymm initial.bounds.2 ?_
    exact div_le_div_of_nonneg_right (k ▸ w) (by norm_num : (0:ℝ) ≤ 2)
  have y : final.I = initial.I :=
    congrArg (fun v : ℝ => v/2)
      (Slice.full _ (quadratic (before false) (before true))
        (complete_equiv _ _ move))
  exact ⟨e,y.trans e⟩

def register : Channel A := ⟨sensor Prod.snd,sensor Prod.fst,0,le_rfl⟩

theorem square (i : Bit → Bool) : Z i * Z i = 1 := by
  rw [Z,diagonal_mul_diagonal]
  apply Matrix.ext
  intro a b
  simp only [diagonal_apply,Function.comp_apply,one_apply]
  cases i a <;> simp [value]

theorem first_price (b : Bool) :
    mean (before b) register = 1 ∧ force (before b) register = 0 ∧
      covariance (before b) register = 0 := by
  rw [covariance,symmetrized]
  simp only [mean,force,register,sensor,first,Z,diagonal_mul_diagonal]
  norm_num [diagonal_apply,value,f,d]

theorem joint (b : Bool) :
    mean (after b) register = 0 ∧ force (after b) register = 0 ∧
    baseline (after b) register = 1 ∧ noise (after b) register = 1 ∧
    jordan (after b) register = 1 ∧ covariance (after b) register = 1 := by
  have k (i : Bit → Bool) : moment (after b) 1 (sensor i) = 1 := by
    have hx : star (Z i) = Z i := (sensor i).property
    simp only [moment,weight,sensor,star_one,mul_one,hx,square,(after b).unit,div_one]
  rw [covariance,symmetrized,baseline,noise]
  simp only [mean,force,register,k]
  simp only [sensor,last,Z,diagonal_mul_diagonal]
  norm_num [diagonal_apply,value,f,g]

theorem prices (b : Bool) (a l : ℝ) :
    price (after b) register a l = a^2+(1+l)^2 := by
  obtain ⟨s,t,m,n,j,_⟩ := joint b
  rw [polynomial,s,t,m,n,j]
  ring

theorem measured (b : Bool) :
    S (after b) register final 0 (-1) = 1/2 ∧
    S (after b) register final 0 1 = 1/10 ∧
    (emit (after b) register final).covariance = 1 := by
  rw [(formulas _ _ _ _ _).1,(formulas _ _ _ _ _).1,
    (extracted _ _ _ (complete.2.symm ▸ (by norm_num : (0:ℝ) < 1/2) :
      0 < final.I)).1,complete.2,prices,prices,(joint b).2.2.2.2.2]
  norm_num

end SymmetryOrder.Reaction.Kick
