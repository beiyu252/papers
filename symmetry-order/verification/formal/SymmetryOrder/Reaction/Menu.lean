import SymmetryOrder.Reaction.Register

noncomputable section

namespace SymmetryOrder.Reaction.Spectrum

open Pauli Closed

/-!
# The actually generated laboratory algebra

Only spin matrices and the apparatus Hamiltonian and stresses are
primitive. The inaccessible sector is not an input to synthesis.
-/

def uniform (M : Q) : Lab := fun _ => M

inductive Can (a : ℝ) : Lab → Prop where
  | spin (M : Q) : Can a (uniform M)
  | level : Can a (H a)
  | source : Can a (T a)
  | pressure : Can a (W a)
  | add {M N} : Can a M → Can a N → Can a (M+N)
  | mul {M N} : Can a M → Can a N → Can a (M*N)
  | adj {M} : Can a M → Can a (star M)
  | scale (v : ℝ) {M} : Can a M → Can a (v • M)

theorem prior_values {a : ℝ} (h : a ≤ 1) (j : Bool) :
    curve j a = a ∧ deriv (curve j) a = 1 := by
  obtain ⟨p,_,q,e⟩ := prior j h
  exact ⟨q, by rw [formula,p,e]; ring⟩

theorem blind {a : ℝ} (h : a ≤ 1) {M : Lab} (p : Can a M) : M false = M true := by
  induction p with
  | spin => rfl
  | level | source | pressure =>
    simp only [H,T,W,instrument,generator,density,stress,
      fun j => (prior_values h j).1, fun j => (prior_values h j).2]
  | add _ _ e f => rw [Pi.add_apply,Pi.add_apply,e,f]
  | mul _ _ e f => rw [Pi.mul_apply,Pi.mul_apply,e,f]
  | adj _ e => rw [Pi.star_apply,Pi.star_apply,e]
  | scale v _ e => rw [Pi.smul_apply,Pi.smul_apply,e]

def forSpin := op 3 (0,0,1)
def inverse := op (3/8) (0,0,-1/8)

theorem factor (a : ℝ) (j : Bool) : H a j = (V*curve j a) • forSpin := by
  apply Matrix.ext
  intro i k
  fin_cases i <;> fin_cases k <;>
    simp [H,forSpin,instrument,generator,K,axis,op,Complex.real_smul] <;> ring

theorem right : forSpin*inverse = 1 := by
  apply Matrix.ext
  intro i k
  fin_cases i <;> fin_cases k <;>
    norm_num [forSpin,inverse,op,Matrix.mul_apply,Fin.sum_univ_two,Matrix.one_apply]

def gap (a : ℝ) := V*curve true a-V*curve false a

theorem inverse_block {a : ℝ} (h : 1 < a) :
    (H a true-H a false)*((gap a)⁻¹ • inverse) = 1 := by
  have n : gap a ≠ 0 := by
    have q : curve false a = a := by simp [curve,cut]
    exact sub_ne_zero.mpr (mul_lt_mul_of_pos_left ((strict h).2.trans_eq q.symm) vol).ne
  rw [factor,factor,← sub_smul]
  change (gap a • forSpin)*((gap a)⁻¹ • inverse) = _
  rw [smul_mul_assoc,mul_smul_comm,smul_smul,mul_inv_cancel₀ n,one_smul,right]

end SymmetryOrder.Reaction.Spectrum
