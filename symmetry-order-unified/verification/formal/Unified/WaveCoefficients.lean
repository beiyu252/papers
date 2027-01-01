import Unified.DistinctGaps

/-! Linear independence of the frequency functions. Coefficient
extraction here is algebraic and does not require convergence or a
choice of a time period. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

def wave (r t : ℝ) : ℂ := Complex.exp (t * (r * Complex.I))

theorem wave_deriv (r t : ℝ) : HasDerivAt (wave r) (wave r t * (r * Complex.I)) t := by
  have h := (((hasDerivAt_id' t).ofReal_comp).mul_const (r * Complex.I)).cexp
  simp only [Complex.ofReal_one,one_mul] at h
  exact h

theorem wave_zero (t : ℝ) : wave 0 t = 1 := by simp [wave]

theorem wave_norm (r t : ℝ) : ‖wave r t‖ = 1 := by
  rw [wave,← mul_assoc,← Complex.ofReal_mul,Complex.norm_exp_ofReal_mul_I]

theorem wave_add (r s t : ℝ) : wave (r+s) t = wave r t * wave s t := by
  rw [wave,wave,wave,Complex.ofReal_add,add_mul,mul_add,Complex.exp_add]

theorem wave_neg (r t : ℝ) : wave (-r) t = star (wave r t) := by
  have a : wave (-r) t * wave r t = 1 := by rw [← wave_add,neg_add_cancel,wave_zero]
  have b : star (wave r t) * wave r t = 1 := by
    rw [mul_comm,Complex.star_def,Complex.mul_conj,Complex.normSq_eq_norm_sq,
      wave_norm,one_pow,Complex.ofReal_one]
  exact mul_right_cancel₀ (Complex.exp_ne_zero _) (a.trans b.symm)

def character (r : ℝ) : Multiplicative ℝ →* ℂ where
  toFun u := wave r u.toAdd
  map_one' := by change wave r 0 = 1; simp [wave]
  map_mul' u v := by
    change wave r (u.toAdd + v.toAdd) = _
    rw [wave,Complex.ofReal_add,add_mul,Complex.exp_add]
    rfl

theorem injective_character : Function.Injective character := by
  intro a b e
  have eq : wave a = wave b := funext fun t => DFunLike.congr_fun e (Multiplicative.ofAdd t)
  have d := wave_deriv a 0
  rw [eq] at d
  have h := d.unique (wave_deriv b 0)
  exact Complex.ofReal_injective (mul_right_cancel₀ Complex.I_ne_zero
    (mul_left_cancel₀ (Complex.exp_ne_zero _) h))

def harmonic (a : ℝ) : Multiplicative ℝ → ℂ := character a

theorem coefficient (a : ℝ) :
    ∃ f : (Multiplicative ℝ → ℂ) →ₗ[ℂ] ℂ, ∀ b, f (harmonic b) = if b = a then 1 else 0 := by
  classical
  have h : LinearIndependent ℂ harmonic :=
    (linearIndependent_monoidHom (Multiplicative ℝ) ℂ).comp character injective_character
  obtain ⟨g,eq⟩ := LinearMap.exists_leftInverse_of_injective _
    (linearIndependent_iff_ker.mp h)
  refine ⟨(Finsupp.lapply a).comp g,fun b => ?_⟩
  have u := LinearMap.congr_fun eq (Finsupp.single b 1)
  rw [LinearMap.comp_apply,Finsupp.linearCombination_single,one_smul,LinearMap.id_apply] at u
  change g (harmonic b) a = _
  rw [u,Finsupp.single_apply]

end Unified.Lower
