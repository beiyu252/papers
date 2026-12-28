import SymmetryOrder.Reaction.Score

noncomputable section

open Finset

namespace SymmetryOrder.Reaction.Copies

/-!
# Necessary noise for a preparation-independent finite readout

The functions f and v are the conditional mean and variance on the
orthogonal input words. A collective readout is allowed. There is
no access to the unknown preparation parameter except via the state.
-/

variable {N : ℕ} (z : ℝ)

theorem add (f g : Word N → ℝ) : avg z (fun x => f x + g x) = avg z f + avg z g := by
  simp only [avg,mul_add,sum_add_distrib,add_div]

theorem mul (c : ℝ) (f : Word N → ℝ) : avg z (fun x => c * f x) = c * avg z f := by
  simpa only [add_zero] using affine z c 0 f

theorem nonnegative {z : ℝ} (h : |z| ≤ 1) (f : Word N → ℝ)
    (q : ∀ x, 0 ≤ f x) : 0 ≤ avg z f :=
  div_nonneg (sum_nonneg (fun x _ => mul_nonneg (positive h x) (q x))) (by positivity)

def variance (f v : Word N → ℝ) :=
  avg z (fun x => v x + (f x - avg z f)^2)

def loss (f v : Word N → ℝ) (g : ℝ) :=
  avg z (fun x => v x + (f x - avg z f - (g/N)*centered z x)^2)

variable {z : ℝ} (n : 0 < N) {f : Word N → ℝ} {g : ℝ}
    (d : HasDerivAt (fun t => avg t f) g z)

include n d

theorem exact_loss (v : Word N → ℝ) :
    variance z f v = g^2*(1-z^2)/N + loss z f v g := by
  have h (x : Word N) : v x + (f x-avg z f - (g/N)*centered z x)^2 =
      (v x+(f x-avg z f)^2) + (-2*g/N)*(centered z x*f x) +
        (2*g/N*avg z f)*centered z x + (g/N)^2*(centered z x)^2 := by ring
  unfold loss
  simp_rw [h]
  rw [add,add,add,mul z (-2*g/N),mul z (2*g/N*avg z f),mul z ((g/N)^2),
    response _ d,zero,fisher,← variance]
  have hn : (0:ℝ) < N := by exact_mod_cast n
  field_simp
  ring

theorem bound (p : |z| ≤ 1) {v : Word N → ℝ} (w : ∀ x, 0 ≤ v x) :
    g^2*(1-z^2)/N ≤ variance z f v := by
  rw [exact_loss n d]
  exact le_add_of_nonneg_right (nonnegative p _ fun x => add_nonneg (w x) (sq_nonneg _))

theorem obstruction (p : |z| < 1) (h : g ≠ 0) {v : Word N → ℝ} (w : ∀ x, 0 ≤ v x) :
    0 < variance z f v := by
  have z0 : 0 < 1-z^2 := by nlinarith [sq_abs z,abs_nonneg z]
  exact lt_of_lt_of_le (by positivity) (bound n d p.le w)

omit d in
theorem sharp (a g z : ℝ) :
    let m := fun x : Word N => (g/N)*score x + a
    (∀ t, avg t m = g*t+a) ∧ variance z m 0 = g^2*(1-z^2)/N := by
  have hn : (0:ℝ) < N := by exact_mod_cast n
  let m := fun x : Word N => (g/N)*score x + a
  have e (t : ℝ) : avg t m = g*t+a := by
    rw [show m = _ from (rfl : m = fun x => (g/N)*score x + a),affine,expected]
    field_simp
  have d : HasDerivAt (fun t => avg t m) g z := by
    simp_rw [e]
    simpa only [mul_one] using ((hasDerivAt_id' z).const_mul g).add_const a
  refine ⟨e,?_⟩
  change variance z m 0 = _
  rw [exact_loss n d,loss,e]
  have c (x : Word N) : m x - (g*z+a) - g/N*centered z x = 0 := by
    unfold m centered
    field_simp
    ring
  simp only [c,Pi.zero_apply,zero_pow (by norm_num : 2 ≠ 0),add_zero,constant]

end SymmetryOrder.Reaction.Copies
