import SymmetryOrderLaw.Density

/-!
Both directions of the all-time frozen-projector criterion. A pointwise
zero sum within a degenerate block alone does not assert zero splitting.
This file uses the trace powers over the whole time interval.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder InnerProductSpace

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {A B : Mat d}

open Polynomial

theorem power_rate {ρ : ℝ → Mat d} {V : Mat d} {t : ℝ}
    (h : HasDerivAt ρ V t) (n : ℕ) :
    HasDerivAt (fun s => ((ρ s)^(n+1)).trace.re)
      ((n+1:ℝ) * reading ((ρ t)^n) V) t := by
  have hpow := realTrace_derivative (h.fun_pow' (n+1))
  have he : (∑ i ∈ range (n+1), ρ t ^ ((n+1).pred - i) * V * ρ t ^ i).trace.re =
      ((n+1:ℝ) * reading ((ρ t)^n) V) := by
    rw [trace_sum, Complex.re_sum]
    calc
      _ = ∑ _i ∈ range (n+1), reading ((ρ t)^n) V := by
        apply Finset.sum_congr rfl
        intro i hi
        have hi' := Finset.mem_range.mp hi
        rw [trace_mul_cycle, ← pow_add, Nat.pred_succ, Nat.add_sub_of_le (by omega)]
        rfl
      _ = _ := by simp
  rw [he] at hpow
  exact hpow

theorem interpolate_zero (ha : A.IsHermitian) (V : Mat d)
    (h : ∀ n : ℕ, reading (A^n) V = 0)
    {a : ℝ} (hmem : a ∈ levels ha) : reading (block ha a) V = 0 := by
  have hp (p : Polynomial ℝ) : against V ha (fun z => p.eval z) = 0 := by
    induction p using Polynomial.induction_on' with
    | add p q hp hq =>
      unfold against at *
      simp only [eval_add, add_mul, Finset.sum_add_distrib, hp, hq, add_zero]
    | monomial n c =>
      have ex := (against_power V ha n).trans (h n)
      unfold against at *
      simp only [eval_monomial, mul_assoc, ← Finset.mul_sum, ex, mul_zero]
  obtain ⟨p,hp'⟩ := interpolate_on (levels ha) (fun z => if z = a then 1 else 0)
  have h0 := hp p
  unfold against at h0
  have he : ∑ z ∈ levels ha, p.eval z * reading (block ha z) V =
      ∑ z ∈ levels ha, if z = a then reading (block ha z) V else 0 := by
    apply Finset.sum_congr rfl
    intro z hz
    rw [hp' z hz]
    split <;> simp
  rw [sum_ite_eq', if_pos hmem] at he
  exact he.symm.trans h0

theorem powers_of_multiplicity {ι : Type} [Fintype ι] (x y : ι → ℝ)
    (h : ∀ a : ℝ, (univ.filter (fun i => x i = a)).card =
      (univ.filter (fun i => y i = a)).card) (n : ℕ) :
    ∑ i, (x i)^n = ∑ i, (y i)^n := by
  let s := univ.image x ∪ univ.image y
  have he (z : ι → ℝ) (hz : ∀ i, z i ∈ s) :
      ∑ i, (z i)^n = ∑ a ∈ s, ((univ.filter (fun i => z i = a)).card:ℝ) * a^n := by
    calc
      _ = ∑ i, ∑ a ∈ s, if z i = a then a^n else 0 := by
        apply Finset.sum_congr rfl
        intro i _
        rw [sum_ite_eq, if_pos (hz i)]
      _ = _ := by
        rw [Finset.sum_comm]
        simp only [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  have hx (i : ι) : x i ∈ s := mem_union_left _ (mem_image_of_mem _ (mem_univ i))
  have hy (i : ι) : y i ∈ s := mem_union_right _ (mem_image_of_mem _ (mem_univ i))
  rw [he x hx, he y hy]
  exact Finset.sum_congr rfl (fun a _ => by rw [h a])

def SpectrallyConstant (ρ : ℝ → Mat d) (hh : ∀ t, (ρ t).IsHermitian) : Prop :=
  ∀ u v a : ℝ, (univ.filter (fun i => (hh u).eigenvalues i = a)).card =
    (univ.filter (fun i => (hh v).eigenvalues i = a)).card

def DriftFree (ρ : ℝ → Mat d) (hh : ∀ t, (ρ t).IsHermitian) : Prop :=
  ∀ t, ∀ a ∈ levels (hh t), reading (block (hh t) a) (deriv ρ t) = 0

theorem drift_iff_spectrum {ρ : ℝ → Mat d} (hh : ∀ t, (ρ t).IsHermitian)
    (hd : Differentiable ℝ ρ) : DriftFree ρ hh ↔ SpectrallyConstant ρ hh := by
  constructor
  · intro hz u v
    apply same_multiplicity
    intro n
    have hf (t : ℝ) : HasDerivAt (fun s => ((ρ s)^n).trace.re) 0 t :=
      stationary_trace_power (hd t).hasDerivAt n
        (vanishing_power_pairing (hh t) _ (hz t) _)
    rw [← trace_moment (hh u), ← trace_moment (hh v)]
    exact is_const_of_deriv_eq_zero (f := fun s => ((ρ s)^n).trace.re)
      (fun x => (hf x).differentiableAt) (fun x => (hf x).deriv) u v
  · intro hs t a ha
    refine interpolate_zero (hh t) (deriv ρ t) (fun n => ?_) ha
    have hc : (fun s => ((ρ s)^(n+1)).trace.re) =
        (fun _ : ℝ => ((ρ t)^(n+1)).trace.re) := by
      funext s
      rw [trace_moment (hh s), trace_moment (hh t)]
      exact powers_of_multiplicity _ _ (hs s t) (n+1)
    have h := power_rate (hd t).hasDerivAt n
    rw [hc] at h
    have he := h.unique (hasDerivAt_const t (((ρ t)^(n+1)).trace.re))
    exact (mul_eq_zero.mp he).resolve_left (by positivity)

end

end SymmetryOrderLaw
