import SymmetryOrderLaw.Branches
import SymmetryOrderLaw.Moments
import SymmetryOrderLaw.Spectral
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
The matrix theorem. Derivatives are taken only of the state, powers of the
state and readouts with a frozen projection. No choice of differentiable
eigenvectors or differentiable ordered eigenvalues is made.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]

/-- A Born readout as a real linear functional on all complex matrices. -/
def reading (P A : Mat d) : ℝ := (P * A).trace.re

def realTrace (d : Type) [Fintype d] [DecidableEq d] : Mat d →L[ℝ] ℝ :=
  Complex.reCLM.comp (Matrix.traceLinearMap d ℝ ℂ).toContinuousLinearMap

theorem realTrace_derivative {ρ : ℝ → Mat d} {V : Mat d} {t : ℝ}
    (h : HasDerivAt ρ V t) :
    HasDerivAt (fun s => (ρ s).trace.re) V.trace.re t :=
  (realTrace d).hasFDerivAt.comp_hasDerivAt t h

theorem reading_derivative (P : Mat d) {ρ : ℝ → Mat d} {V : Mat d} {t : ℝ}
    (h : HasDerivAt ρ V t) :
    HasDerivAt (fun s => reading P (ρ s)) (reading P V) t :=
  realTrace_derivative (h.const_mul P)

theorem vanishing_power_pairing {A : Mat d} (h : A.IsHermitian) (V : Mat d)
    (hz : ∀ a ∈ univ.image h.eigenvalues, reading (block h a) V = 0)
    (n : ℕ) : reading (A^n) V = 0 := by
  unfold reading
  rw [block_expansion h, Finset.sum_mul, trace_sum, Complex.re_sum]
  apply Finset.sum_eq_zero
  intro a ha
  rw [smul_mul_assoc, trace_smul, smul_eq_mul, ← Complex.ofReal_pow,
    Complex.re_ofReal_mul]
  exact mul_eq_zero_of_right _ (hz a ha)

theorem stationary_trace_power {ρ : ℝ → Mat d} {V : Mat d} {t : ℝ}
    (h : HasDerivAt ρ V t) (n : ℕ) (hzero : reading ((ρ t)^n.pred) V = 0) :
    HasDerivAt (fun s => ((ρ s)^n).trace.re) 0 t := by
  have hpow := realTrace_derivative (h.fun_pow' n)
  have he : (∑ i ∈ range n, ρ t ^ (n.pred - i) * V * ρ t ^ i).trace.re = 0 := by
    rw [trace_sum, Complex.re_sum]
    refine Finset.sum_eq_zero (fun i hi => ?_)
    have hi' := Finset.mem_range.mp hi
    rw [trace_mul_cycle, ← pow_add, Nat.add_sub_of_le (show i ≤ n.pred by rw [Nat.pred_eq_sub_one]; omega)]
    exact hzero
  rw [he] at hpow
  exact hpow

/-- The test is required only for distinct eigenvalues present at time t. -/
def Tested (ρ : ℝ → Mat d) (hh : ∀ t, (ρ t).IsHermitian) : Prop :=
  ∀ t, ∀ a ∈ univ.image (hh t).eigenvalues,
    BranchTest (fun s => reading (block (hh t) a) (ρ s)) t

theorem spectral_moments {ρ : ℝ → Mat d}
    (hh : ∀ t, (ρ t).IsHermitian) (hd : Differentiable ℝ ρ)
    (ht : Tested ρ hh) (u v : ℝ) (n : ℕ) :
    ∑ i, ((hh u).eigenvalues i)^n = ∑ i, ((hh v).eigenvalues i)^n := by
  let f := fun s => ((ρ s)^n).trace.re
  have hf (t : ℝ) : HasDerivAt f 0 t := by
    have h := (hd t).hasDerivAt
    apply stationary_trace_power h
    apply vanishing_power_pairing (hh t)
    intro a ha
    exact branch_rate_zero (ht t a ha) (reading_derivative _ h)
  rw [← trace_moment (hh u), ← trace_moment (hh v)]
  exact is_const_of_deriv_eq_zero (f := f) (fun x => (hf x).differentiableAt)
    (fun x => (hf x).deriv) u v

/-- Equality of the entire eigenvalue multiset, including the kernel. -/
theorem isospectral {ρ : ℝ → Mat d} (hh : ∀ t, (ρ t).IsHermitian)
    (hd : Differentiable ℝ ρ) (ht : Tested ρ hh) (u v a : ℝ) :
    (univ.filter (fun i => (hh u).eigenvalues i = a)).card =
      (univ.filter (fun i => (hh v).eigenvalues i = a)).card :=
  same_multiplicity (spectral_moments hh hd ht u v) a

def entropyBits (x : d → ℝ) : ℝ :=
  ∑ i, -(x i * Real.log (x i)) / Real.log 2

def deficit (x : d → ℝ) : ℝ :=
  Real.log (Fintype.card d) / Real.log 2 - entropyBits x

theorem entropy_invariant {ρ : ℝ → Mat d}
    (hh : ∀ t, (ρ t).IsHermitian) (hd : Differentiable ℝ ρ)
    (ht : Tested ρ hh) (u v : ℝ) :
    entropyBits (hh u).eigenvalues = entropyBits (hh v).eigenvalues :=
  all_statistics (spectral_moments hh hd ht u v) (fun x => -(x * Real.log x) / Real.log 2)

theorem conservation {ρ : ℝ → Mat d}
    (hh : ∀ t, (ρ t).IsHermitian) (hd : Differentiable ℝ ρ)
    (ht : Tested ρ hh) (u v : ℝ) :
    deficit (hh u).eigenvalues = deficit (hh v).eigenvalues := by
  unfold deficit
  rw [entropy_invariant hh hd ht u v]

/-- Transfer to a separately justified operational decomposition. -/
theorem sum_conservation {ρ : ℝ → Mat d}
    (hh : ∀ t, (ρ t).IsHermitian) (hd : Differentiable ℝ ρ)
    (ht : Tested ρ hh) (sym ord : ℝ → ℝ)
    (decomp : ∀ t, sym t + ord t = deficit (hh t).eigenvalues) (u v : ℝ) :
    sym u + ord u = sym v + ord v := by
  rw [decomp u, decomp v, conservation hh hd ht u v]

end

end SymmetryOrderLaw
