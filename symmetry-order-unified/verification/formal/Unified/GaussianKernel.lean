import Unified.GaussianAxis

/-! Weyl phases, the coherent kernel and positivity on every finite set.
No postulated state, CCR representation or evolution operator occurs here. -/
noncomputable section
namespace Unified.Coherent
open Slab ComplexConjugate

def phase (s : ℝ) := Complex.exp (((s/2 : ℝ):ℂ)*Complex.I)

theorem phase_zero : phase 0 = 1 := by simp [phase]

theorem phase_sum (s t : ℝ) : phase (s+t) = phase s * phase t := by
  rw [phase,add_div,Complex.ofReal_add,add_mul,Complex.exp_add]
  rfl

theorem phase_conj (s : ℝ) : conj (phase s) = phase (-s) := by
  rw [phase,← Complex.exp_conj,map_mul,Complex.conj_ofReal,Complex.conj_I,phase,neg_div,
    Complex.ofReal_neg,mul_neg,neg_mul]

variable {I : Type*} (d : I → ℝ)

def twist (x y : Phase I) := phase (-symp x y)

def amplitude (d : I → ℝ) (x : Phase I) : ℂ := Complex.exp ((-size d x/2 : ℝ):ℂ)

def kernel (d : I → ℝ) (x y : Phase I) := amplitude d (y-x) * phase (symp x y)

theorem cocycle (u v x : Phase I) :
    twist v x * twist u (v+x) = twist u v * twist (u+v) x := by
  unfold twist
  rw [← phase_sum,← phase_sum,plus_left,plus_right]
  congr 1
  ring

theorem amp_conj (x : Phase I) : conj (amplitude d x) = amplitude d x := by
  rw [amplitude,← Complex.exp_conj,Complex.conj_ofReal]

theorem amp_zero : amplitude d 0 = 1 := by simp [amplitude,size_zero]

theorem conjugate (x y : Phase I) : conj (kernel d y x) = kernel d x y := by
  unfold kernel
  rw [map_mul,amp_conj,phase_conj,← anti x y]
  rw [show amplitude d (x-y) = amplitude d (y-x) by
    rw [← neg_sub y x,amplitude,size_neg,amplitude]]

theorem diagonal (x : Phase I) : kernel d x x = 1 := by
  rw [kernel,sub_self,self,phase_zero,amp_zero,one_mul]

theorem covariance (u x y : Phase I) :
    conj (twist u x) * twist u y * kernel d (u+x) (u+y) = kernel d x y := by
  unfold kernel twist
  rw [add_sub_add_left_eq_sub,phase_conj,neg_neg,← phase_sum,
    mul_left_comm,← phase_sum,plus_left,plus_right,plus_right,self,anti x u]
  congr 2
  ring

theorem factor (hd : ∀ i, 0 < d i) {M : Finset I} {x y : Phase I}
    (hx : x.support ⊆ M) (hy : y.support ⊆ M) :
    kernel d x y = conj (amplitude d x) * amplitude d y * Complex.exp (gram M (wave d) x y) := by
  rw [kernel,gram_identity d hd hx hy,amp_conj]
  unfold amplitude phase
  rw [← Complex.exp_add,← Complex.exp_add,← Complex.exp_add]
  congr 1
  push_cast
  ring

theorem positive (hd : ∀ i, 0 < d i) (S : Finset (Phase I)) (c : Phase I → ℂ) :
    0 ≤ (formSum S c (kernel d)).re := by
  classical
  let M := S.biUnion Finsupp.support
  have sub (x : Phase I) (hx : x ∈ S) : x.support ⊆ M :=
    Finset.subset_biUnion_of_mem Finsupp.support hx
  have e : formSum S c (kernel d) = formSum S (fun x => c x * amplitude d x)
      (fun x y => Complex.exp (gram M (wave d) x y)) := by
    unfold formSum
    refine Finset.sum_congr rfl fun x hx => Finset.sum_congr rfl fun y hy => ?_
    dsimp only
    rw [factor d hd (sub x hx) (sub y hy),map_mul]
    ring
  rw [e]
  exact exp_gram _ _ _ _

end Unified.Coherent
