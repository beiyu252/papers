import Unified.RootNeighborhood

/-!
Logarithmic return periods. For two continued sheets with the same
ordered root tuple, subtract the entropy identities as identities of germs.
The integer relation obtained this way is stronger than equality at a point.
-/
noncomputable section
namespace Unified.LogPeriods

open Filter Topology Finset BranchModel

variable {I : Type} [Fintype I]

def period : ℂ := 2 * Real.pi * Complex.I

theorem period_ne : period ≠ 0 :=
  mul_ne_zero (mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr Real.pi_pos.ne'))
    Complex.I_ne_zero

def height (k : I → ℤ) (L : I → ℂ → ℂ) (z : ℂ) : ℂ := ∑ i, (k i : ℂ) * L i z

def moment (n : I → ℤ) (L : I → ℂ → ℂ) (z : ℂ) : ℂ :=
  ∑ i, (n i : ℂ) * Complex.exp (L i z)

def entropy (L : I → ℂ → ℂ) (z : ℂ) : ℂ := ∑ i, Complex.exp (L i z) * L i z

structure Sheet (P : I → Curve) (k : I → ℤ) (c z : ℂ) (L : I → ℂ → ℂ) : Prop where
  hol : ∀ i, AnalyticAt ℂ (L i) z
  roots : ∀ i, ∀ᶠ u in 𝓝 z, atPoint (P i) u (Complex.exp (L i u)) = 0
  conserved : ∀ᶠ u in 𝓝 z, entropy L u = c
  product : ∀ᶠ u in 𝓝 z, Complex.exp (height k L u) = u
  relations : ∀ n : I → ℤ, (∀ᶠ u in 𝓝 z, moment n L u = 0) → ∑ i, k i * n i = 0

def Lift (P : I → Curve) (k : I → ℤ) (c z v : ℂ) : Prop :=
  ∃ L, Sheet P k c z L ∧ height k L z = v

variable {P : I → Curve} {k n : I → ℤ} {c z : ℂ} {L M : I → ℂ → ℂ}

theorem exp_shift (z : ℂ) (n : ℤ) :
    Complex.exp (z + n * period) = Complex.exp z := by
  rw [Complex.exp_add,show Complex.exp (n*period) = 1 from Complex.exp_int_mul_two_pi_mul_I n,
    mul_one]

theorem periods (hr : ∀ i, Regular (P i) z) (hl : Sheet P k c z L) (hm : Sheet P k c z M)
    (he : ∀ i, Complex.exp (L i z) = Complex.exp (M i z)) :
    ∃ n : I → ℤ, ∀ᶠ w in 𝓝 z, ∀ i, L i w = M i w + n i * period := by
  choose n hn using fun i => Complex.exp_eq_exp_iff_exists_int.mp (he i)
  refine ⟨n,eventually_all.mpr fun i => ?_⟩
  have e : ∀ᶠ w in 𝓝 z, atPoint (P i) w (Complex.exp (M i w + n i * period)) = 0 := by
    simp only [exp_shift]
    exact hm.roots i
  exact unique_log (x := id) (hr i) continuousAt_id (hl.hol i).continuousAt
    ((hm.hol i).continuousAt.add continuousAt_const) (hn i) (hl.roots i) e

theorem subtract_entropy (hl : Sheet P k c z L) (hm : Sheet P k c z M)
    (hn : ∀ᶠ w in 𝓝 z, ∀ i, L i w = M i w + n i * period) :
    ∀ᶠ w in 𝓝 z, moment n M w = 0 := by
  filter_upwards [hn,hl.conserved,hm.conserved] with w e u v
  apply mul_right_cancel₀ period_ne
  rw [zero_mul]
  calc
    _ = entropy L w - entropy M w := by
      unfold entropy moment
      rw [sum_mul,← sum_sub_distrib]
      apply sum_congr rfl
      intro i _
      rw [e,exp_shift]
      ring
    _ = 0 := by rw [u,v,sub_self]

theorem return_value (hr : ∀ i, Regular (P i) z) (hl : Sheet P k c z L) (hm : Sheet P k c z M)
    (he : ∀ i, Complex.exp (L i z) = Complex.exp (M i z)) :
    height k L z = height k M z := by
  obtain ⟨m,em⟩ := periods hr hl hm he
  have km := hm.relations m (subtract_entropy hl hm em)
  have h : ∑ i, (k i : ℂ) * m i = 0 := by exact_mod_cast km
  unfold height
  simp only [em.self_of_nhds,mul_add,sum_add_distrib,← mul_assoc,← sum_mul,h,zero_mul,add_zero]

theorem finite_heights (hr : ∀ i, Regular (P i) z) (k : I → ℤ) (c : ℂ) :
    {v | Lift P k c z v}.Finite := by
  classical
  let S := {v | Lift P k c z v}
  choose l data using fun v : S => (show Lift P k c z v from v.2)
  let tuple (v : S) (i : I) : rootsAt (P i) z :=
    ⟨_,(mem_rootsAt (hr i)).mpr ((data v).1.roots i).self_of_nhds⟩
  refine Set.finite_coe_iff.mp (Finite.of_injective tuple ?_)
  intro v w h
  apply Subtype.ext
  rw [← (data v).2,← (data w).2]
  exact return_value hr (data v).1 (data w).1 (fun i => congrArg Subtype.val (congrFun h i))

end Unified.LogPeriods
