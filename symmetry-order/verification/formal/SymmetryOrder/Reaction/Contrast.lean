import SymmetryOrder.Reaction.Basis

noncomputable section

namespace SymmetryOrder.Reaction.Pauli

open Prediction Rate

/-!
# Closed form for every pair of qubit preparations, including coincident pure states
-/

def info (r s : Tri) (p : ball r) (q : ball s) :=
  (observe (prepare r p) (prepare s q)).I

def center (r s : Tri) := (1/2:ℝ) • (r+s)
def gap (r s : Tri) := (1/2:ℝ) • (r-s)

def quotient (m u : Tri) := (norm2 u + (inner3 m u)^2/(1-norm2 m))/2

theorem zero_margin {m u : Tri} (p : ball (m+u)) (q : ball (m-u))
    (e : 1-norm2 m = 0) : u = 0 := by
  apply (zero_test _).mp
  linarith [margin p q,positive_sq u]

theorem all {m u : Tri} (p : ball (m+u)) (q : ball (m-u)) :
    info (m+u) (m-u) p q = quotient m u := by
  let a := -inner3 m u / (1-norm2 m)
  have e : (1-norm2 m)*a = -inner3 m u := by
    by_cases h : 1-norm2 m = 0
    · rw [h,zero_mul,zero_margin p q h]
      simp [inner3]
    exact mul_div_cancel₀ _ h
  have f : (1-norm2 m)*a^2 = (inner3 m u)^2/(1-norm2 m) := by
    rw [pow_two,← mul_assoc,e]
    unfold a
    ring
  exact (value p q e).trans (by rw [f]; rfl)

theorem contrast (r s : Tri) (p : ball r) (q : ball s) :
    info r s p q = quotient (center r s) (gap r s) := by
  have a : center r s + gap r s = r := by ext <;> simp [center,gap] <;> ring
  have b : center r s - gap r s = s := by ext <;> simp [center,gap] <;> ring
  have e := all (m := center r s) (u := gap r s) (a.symm ▸ p) (b.symm ▸ q)
  simpa only [a,b] using e

theorem pure {r s : Tri} (p : norm2 r = 1) (q : norm2 s = 1) :
    info r s p.le q.le = (1-inner3 r s)/4 := by
  have a : inner3 (center r s) (gap r s) = (norm2 r-norm2 s)/4 := by
    simp [center,gap,inner3,sq_components]
    ring
  have b : norm2 (gap r s) = (norm2 r+norm2 s-2*inner3 r s)/4 := by
    simp [gap,sq_components,inner3]
    ring
  rw [contrast,quotient,a,b,p,q,sub_self,zero_div,zero_pow (by norm_num : 2 ≠ 0),zero_div]
  ring

theorem contrast_iff {r s : Tri} (p : ball r) (q : ball s) :
    info r s p q = 0 ↔ r = s := by
  rw [contrast,quotient]
  have a : center r s + gap r s = r := by ext <;> simp [center,gap] <;> ring
  have b : center r s - gap r s = s := by ext <;> simp [center,gap] <;> ring
  have c := margin (m := center r s) (u := gap r s) (a.symm ▸ p) (b.symm ▸ q)
  constructor
  · intro h
    have n : 0 ≤ 1-norm2 (center r s) := by linarith [positive_sq (gap r s)]
    have g : norm2 (gap r s) = 0 := by
      linarith [positive_sq (gap r s),
        div_nonneg (sq_nonneg (inner3 (center r s) (gap r s))) n]
    rw [(zero_test _).mp g,add_zero] at a
    rw [(zero_test _).mp g,sub_zero] at b
    exact a.symm.trans b
  intro h
  simp [h,gap,inner3,norm2]

end SymmetryOrder.Reaction.Pauli
