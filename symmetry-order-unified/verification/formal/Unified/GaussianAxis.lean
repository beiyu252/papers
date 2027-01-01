import Unified.ModeSpace
import Unified.GramPositive

/-! Gaussian polarizations for algebraic phase data. The imaginary part
of the one-particle Gram form fixes one half of the canonical bracket. -/
noncomputable section
namespace Unified.Coherent
open Slab ComplexConjugate

def cost (d : ℝ) (x : Plane) := (d*x.1)^2 + (x.2/(2*d))^2

def coord (d : ℝ) (x : Plane) : ℂ :=
  ((d*x.1 : ℝ):ℂ) + ((x.2/(2*d) : ℝ):ℂ) * Complex.I

theorem one_mode {d : ℝ} (hd : 0 < d) (x y : Plane) :
    conj (coord d x) * coord d y =
      (((cost d x + cost d y - cost d (y-x))/2 : ℝ):ℂ) +
        (((bracket x y)/2 : ℝ):ℂ)*Complex.I := by
  apply Complex.ext <;>
    simp only [coord,bracket,cost,Complex.mul_re,Complex.mul_im,Complex.conj_re,Complex.conj_im,
      Complex.add_re,Complex.add_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,
      Prod.fst_sub,Prod.snd_sub,zero_add,add_zero,mul_one,mul_zero,sub_zero]
  · ring
  · field_simp
    ring

variable {I : Type*} (d : I → ℝ)

def size (d : I → ℝ) (x : Phase I) := ∑ᶠ i, cost (d i) (x i)

def wave (d : I → ℝ) (x : Phase I) (i : I) := coord (d i) (x i)

theorem size_zero : size d 0 = 0 := by simp [size,cost]

theorem size_neg (x : Phase I) : size d (-x) = size d x := by
  unfold size
  exact congrArg finsum (funext fun i => by simp [cost,neg_div])

theorem size_atom (i : I) (x : Plane) : size d (Finsupp.single i x) = cost (d i) x := by
  classical
  unfold size
  rw [finsum_eq_single _ i]
  · rw [Finsupp.single_eq_same]
  · intro j ne
    rw [Finsupp.single_eq_of_ne ne]
    simp [cost]

theorem size_split {x y : Phase I} (h : ∀ i, x i = 0 ∨ y i = 0) :
    size d (x+y) = size d x + size d y := by
  have e (i : I) : cost (d i) ((x+y) i) = cost (d i) (x i) + cost (d i) (y i) := by
    rcases h i with s|s <;> simp [s,cost]
  have fin (z : Phase I) : (Function.support fun i => cost (d i) (z i)).Finite :=
    z.finite_support.subset fun i hi hz => hi (by simp [hz,cost])
  simp only [size,e,finsum_add_distrib (fin x) (fin y)]

theorem size_on {M : Finset I} (x : Phase I) (hx : x.support ⊆ M) :
    size d x = ∑ i ∈ M, cost (d i) (x i) := by
  refine finsum_eq_sum_of_support_subset _ (fun i h => hx (Finsupp.mem_support_iff.mpr ?_))
  intro e
  exact h (by simp [e,cost])

theorem bracket_on {M : Finset I} (x y : Phase I) (hx : x.support ⊆ M) :
    symp x y = ∑ i ∈ M, bracket (x i) (y i) := by
  refine finsum_eq_sum_of_support_subset _ (fun i h => hx (Finsupp.mem_support_iff.mpr ?_))
  intro e
  exact h (by simp [e,bracket])

theorem gram_identity (hd : ∀ i, 0 < d i) {M : Finset I} {x y : Phase I}
    (hx : x.support ⊆ M) (hy : y.support ⊆ M) :
    gram M (wave d) x y = (((size d x + size d y - size d (y-x))/2 : ℝ):ℂ) +
      ((symp x y/2 : ℝ):ℂ)*Complex.I := by
  classical
  have sub := Finsupp.support_sub.trans (Finset.union_subset hy hx)
  rw [size_on d x hx,size_on d y hy,size_on d (y-x) sub,bracket_on x y hx,
    ← Finset.sum_add_distrib,← Finset.sum_sub_distrib,Finset.sum_div,Finset.sum_div,
    Complex.ofReal_sum,Complex.ofReal_sum,Finset.sum_mul,← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => one_mode (hd i) (x i) (y i)

end Unified.Coherent
