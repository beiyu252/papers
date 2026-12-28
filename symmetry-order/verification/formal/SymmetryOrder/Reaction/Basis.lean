import SymmetryOrder.Reaction.Pauli
import SymmetryOrder.Rate.Observables

noncomputable section

namespace SymmetryOrder.Reaction.Pauli

open Matrix Prediction Rate

/-!
# All real scores, not just scores on a selected spin axis
-/

def score (P : Meter) : selfAdjoint Q := ⟨op P.a P.v,hermitian _ _⟩

def coordinates (x : Q) : Meter :=
  ⟨((x 0 0).re+(x 1 1).re)/2,
    ((x 1 0).re,(x 1 0).im,((x 0 0).re-(x 1 1).re)/2)⟩

theorem complete (M : selfAdjoint Q) : score (coordinates M) = M := by
  let x : Q := M
  have h : xᴴ = x := M.property
  have e (i j : Fin 2) := congrFun (congrFun h i) j
  have a := congrArg Complex.im (e 0 0)
  have b := congrArg Complex.im (e 1 1)
  have c := congrArg Complex.re (e 0 1)
  have d := congrArg Complex.im (e 0 1)
  simp only [conjTranspose_apply,Complex.star_def,Complex.conj_re,Complex.conj_im] at a b c d
  apply Subtype.ext
  change op (coordinates x).a (coordinates x).v = x
  apply Matrix.ext
  intro i j
  apply Complex.ext <;> fin_cases i <;> fin_cases j <;>
    simp [coordinates,op] <;> linarith

variable {m u : Tri} (p : ball (m+u)) (q : ball (m-u))

def experiment := observe (prepare (m+u) p) (prepare (m-u) q)

theorem gain (P : Meter) :
    (experiment p q).trial.gain (score P) =
      2*inner3 P.v u - (P.a^2+norm2 P.v+2*P.a*inner3 P.v m) := by
  let v := op P.a P.v
  change 2*(((prepare _ p).ev v-(prepare _ q).ev v)/2) -
    ((prepare _ p).ev (v*v)+(prepare _ q).ev (v*v))/2 = _
  unfold v
  rw [expectation _ p P,expectation _ q P,square,expectation _ p ⟨_,_⟩,
    expectation _ q ⟨_,_⟩]
  simp [inner3,Meter.mean]
  ring

theorem optimum {a : ℝ} (e : (1-norm2 m)*a = -inner3 m u) (P : Meter) :
    (norm2 u + (1-norm2 m)*a^2) - (experiment p q).trial.gain (score P) =
      norm2 (P.v - u + P.a • m) + (1-norm2 m)*(P.a-a)^2 := by
  rw [gain]
  simp only [norm2,inner3,Prod.fst_add,Prod.snd_add,Prod.fst_sub,Prod.snd_sub,
    Prod.smul_fst,Prod.smul_snd,smul_eq_mul] at *
  linear_combination 2*P.a*e

include p q in
theorem margin : norm2 m + norm2 u ≤ 1 := by
  have h : norm2 (m+u) + norm2 (m-u) = 2*(norm2 m+norm2 u) := by
    simp [sq_components]
    ring
  linarith [show norm2 (m+u) ≤ 1 from p,show norm2 (m-u) ≤ 1 from q]

theorem value {a : ℝ} (e : (1-norm2 m)*a = -inner3 m u) :
    (experiment p q).I = (norm2 u+(1-norm2 m)*a^2)/2 := by
  apply congrArg (fun x : ℝ => x/2)
  change (experiment p q).trial.total = _
  apply le_antisymm
  · apply Trial.sym_le
    intro x _
    have h := optimum p q e (coordinates x)
    rw [complete] at h
    have z : 0 ≤ 1-norm2 m := by linarith [margin p q, positive_sq u]
    apply sub_nonneg.mp
    rw [h]
    exact add_nonneg (positive_sq _) (mul_nonneg z (sq_nonneg _))
  let P : Meter := ⟨a,u-a • m⟩
  have h := optimum p q e P
  simp only [P,sub_self,sub_sub_cancel_left,neg_add_cancel,
    zero_pow (by norm_num : 2 ≠ 0),mul_zero,add_zero,(zero_test 0).2 rfl,sub_eq_zero] at h
  exact h.trans_le ((experiment p q).trial.universal _)

end SymmetryOrder.Reaction.Pauli
