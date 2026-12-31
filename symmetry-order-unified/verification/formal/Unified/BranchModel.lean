import Unified.ClearBranches
import Unified.GermValues

/-!
A nonconstant algebraic product can itself serve as the independent
coordinate. The resulting two-variable equations have polynomial, rather
than meromorphic, coefficients.
-/
noncomputable section
namespace Unified.BranchModel

open Polynomial IntermediateField ClearBranches Filter Topology Germs

theorem parameter_model {C F : Type} [Field C] [CharZero C] [Field F] [Algebra C F]
    {h x : F} (ht : Transcendental C h) (ha : IsAlgebraic C⟮h⟯ x) (hx : x ≠ 0) :
    ∃ p : C[X][X], Certificate p ∧ eval₂ (aeval h : C[X] →ₐ[C] F).toRingHom x p = 0 := by
  let B := C⟮h⟯
  let z : B := AdjoinSimple.gen C h
  have tz : Transcendental C z :=
    (transcendental_algebraMap_iff (algebraMap B F).injective).mp ht
  letI : Algebra C[X] B := (aeval z).toRingHom.toAlgebra
  haveI : FaithfulSMul C[X] B := (faithfulSMul_iff_algebraMap_injective _ _).mpr
    (transcendental_iff_injective.mp tz)
  haveI : IsFractionRing C[X] B := by
    apply IsFractionRing.of_field
    intro u
    obtain ⟨p,q,hp⟩ := (mem_adjoin_simple_iff C _).mp u.2
    refine ⟨p,q,(algebraMap B F).injective ?_⟩
    change (u : F) = algebraMap B F (aeval z p / aeval z q)
    rw [map_div₀,← aeval_algebraMap_apply,← aeval_algebraMap_apply]
    exact hp
  obtain ⟨p,cert,he⟩ := model C[X] ha hx
  refine ⟨p,cert,?_⟩
  rw [aeval_def,eval₂_map] at he
  have e : (algebraMap B F).comp (algebraMap C[X] B) = (aeval h : C[X] →ₐ[C] F).toRingHom :=
    RingHom.ext fun u => (aeval_algebraMap_apply F z u).symm
  rwa [e] at he

abbrev Curve := ℂ[X][X]

def fiber (p : Curve) (z : ℂ) : ℂ[X] := p.map (evalRingHom z)

def atPoint (p : Curve) (z w : ℂ) : ℂ := (fiber p z).eval w

theorem atPoint_eval (p : Curve) (z w : ℂ) : atPoint p z w = eval₂ (evalRingHom z) w p :=
  eval_map _ _

variable {a : ℝ} {h x : G a} {g f : ℝ → ℂ}

theorem evaluate (q : ℂ[X]) (hg : Rep h g) :
    Rep (aeval h q) (fun t => q.eval (g t)) := by
  induction q using Polynomial.induction_on' with
  | add q r hq hr =>
    simp only [map_add,eval_add]
    exact add_rep hq hr
  | monomial n c =>
    rw [← C_mul_X_pow_eq_monomial,map_mul,map_pow,aeval_C,aeval_X]
    simp only [eval_mul,eval_C,eval_pow,eval_X]
    exact mul_rep (const_rep _ _) (pow_rep hg _)

theorem represent (p : Curve) (hg : Rep h g) (hf : Rep x f) :
    Rep (eval₂ (aeval h : ℂ[X] →ₐ[ℂ] G a).toRingHom x p) (fun t => atPoint p (g t) (f t)) := by
  simp only [atPoint_eval]
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    simp only [eval₂_add]
    exact add_rep hp hq
  | monomial n q =>
    simp only [eval₂_monomial]
    exact mul_rep (evaluate q hg) (pow_rep hf _)

theorem local_equation (ht : Transcendental ℂ h) (ha : IsAlgebraic ℂ⟮h⟯ x)
    (hx : x ≠ 0) (hg : Rep h g) (hf : Rep x f) :
    ∃ p : Curve, Certificate p ∧ ∀ᶠ t in 𝓝[>] a, atPoint p (g t) (f t) = 0 := by
  obtain ⟨p,cert,he⟩ := parameter_model ht ha hx
  exact ⟨p,cert,(rep_iff (represent p hg hf) (zero_rep _)).mp he⟩

end Unified.BranchModel
