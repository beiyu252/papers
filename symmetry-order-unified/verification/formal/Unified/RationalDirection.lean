import Unified.DifferentialFields

/-!
The derivative with respect to a transcendental generator, constructed
by cross multiplication. Choice of numerator and denominator is immaterial.
-/
noncomputable section
namespace Unified.RationalDirection

open Polynomial IntermediateField

variable {E K : Type} [Field E] [Field K] [Algebra E K] {x a b u v : K}

def Jet (E : Type) [Field E] [Algebra E K] (x a u : K) : Prop :=
  ∃ p q : E[X], aeval x q ≠ 0 ∧ aeval x p = a * aeval x q ∧
    aeval x (derivative p) = u * aeval x q + a * aeval x (derivative q)

theorem jet_const (x : K) (c : E) : Jet E x (algebraMap E K c) 0 :=
  ⟨C c, 1, by simp, by simp, by simp⟩

theorem jet_id (E : Type) [Field E] [Algebra E K] (x : K) : Jet E x x 1 :=
  ⟨X, 1, by simp, by simp, by simp⟩

theorem jet_exists (ha : a ∈ E⟮x⟯) : ∃ u, Jet E x a u := by
  obtain ⟨p,q,rfl⟩ := (mem_adjoin_simple_iff E a).mp ha
  by_cases hq : aeval x q = 0
  · rw [hq, div_zero]
    exact ⟨0, by simpa only [map_zero] using jet_const x (0 : E)⟩
  refine ⟨(aeval x (derivative p) - aeval x p / aeval x q * aeval x (derivative q)) /
    aeval x q, p,q,hq,(div_mul_cancel₀ _ hq).symm, ?_⟩
  rw [div_mul_cancel₀ _ hq,sub_add_cancel]

theorem unique (ht : Transcendental E x) (hu : Jet E x a u) (hv : Jet E x a v) : u = v := by
  obtain ⟨p,q,hq,ep,dp⟩ := hu
  obtain ⟨r,s,hs,er,dr⟩ := hv
  have eq : p*s = r*q := by
    apply transcendental_iff_injective.mp ht
    rw [map_mul, map_mul, ep, er]
    ring
  have ed := congrArg (fun t => aeval x (derivative t)) eq
  simp only [derivative_mul, map_mul, map_add, ep, er, dp, dr] at ed
  apply mul_right_cancel₀ (mul_ne_zero hq hs)
  linear_combination ed

theorem jet_add (hu : Jet E x a u) (hv : Jet E x b v) : Jet E x (a+b) (u+v) := by
  obtain ⟨p,q,hq,ep,dp⟩ := hu
  obtain ⟨r,s,hs,er,dr⟩ := hv
  refine ⟨p*s + r*q, q*s, by rw [map_mul]; exact mul_ne_zero hq hs, ?_, ?_⟩
  · simp only [map_mul, map_add, ep, er]
    ring
  · simp only [derivative_mul, map_mul, map_add, ep, er, dp, dr]
    ring

theorem jet_mul (hu : Jet E x a u) (hv : Jet E x b v) : Jet E x (a*b) (a*v + b*u) := by
  obtain ⟨p,q,hq,ep,dp⟩ := hu
  obtain ⟨r,s,hs,er,dr⟩ := hv
  refine ⟨p*r, q*s, by rw [map_mul]; exact mul_ne_zero hq hs, ?_, ?_⟩
  · simp only [map_mul, ep, er]
    ring
  · simp only [derivative_mul, map_mul, map_add, ep, er, dp, dr]
    ring

theorem derivative_exists (ht : Transcendental E x) (hall : ∀ a : K, a ∈ E⟮x⟯) :
    ∃ D : Derivation ℤ K K, D x = 1 ∧ ∀ c : E, D (algebraMap E K c) = 0 := by
  choose f hf using fun a => jet_exists (hall a)
  let d : K →+ K :=
    { toFun := f
      map_zero' := unique ht (hf _) (by simpa only [map_zero] using jet_const x (0 : E))
      map_add' := fun a b => unique ht (hf _) (jet_add (hf a) (hf b)) }
  exact ⟨Derivation.mk' d.toIntLinearMap (fun a b => unique ht (hf _) (jet_mul (hf a) (hf b))),
    unique ht (hf _) (jet_id _ _), fun c => unique ht (hf _) (jet_const x c)⟩

theorem generator_direction (ht : Transcendental E x) (hall : ∀ a : K, a ∈ E⟮x⟯) :
    ∃ D : Derivation ℤ K K, D x = x ∧ ∀ c : E, D (algebraMap E K c) = 0 := by
  obtain ⟨d,dx,dc⟩ := derivative_exists ht hall
  exact ⟨x • d, by rw [Derivation.smul_apply, dx, smul_eq_mul, mul_one],
    fun c => by rw [Derivation.smul_apply, dc, smul_zero]⟩

theorem euler_exists [CharZero E] (ht : Transcendental E x) [FiniteDimensional E⟮x⟯ K] :
    ∃ δ : Derivation ℤ K K, δ x = x ∧ ∀ c : E, δ (algebraMap E K c) = 0 := by
  let F := E⟮x⟯
  let z : F := AdjoinSimple.gen E x
  have tz : Transcendental E z :=
    (transcendental_algebraMap_iff (algebraMap F K).injective).mp ht
  have hall (a : F) : a ∈ E⟮z⟯ := by
    obtain ⟨p,q,h⟩ := (mem_adjoin_simple_iff E _).mp a.2
    apply (mem_adjoin_simple_iff E _).mpr
    refine ⟨p,q,(algebraMap F K).injective ?_⟩
    rw [map_div₀, ← aeval_algebraMap_apply, ← aeval_algebraMap_apply]
    exact h
  obtain ⟨d,dz,dc⟩ := generator_direction tz hall
  letI : Differential F := ⟨d⟩
  letI : Differential K := Differential.differentialFiniteDimensional F K
  letI : DifferentialAlgebra F K := Differential.differentialAlgebraFiniteDimensional
  refine ⟨Differential.deriv, ?_, ?_⟩
  · change Differential.deriv (algebraMap F K z) = _
    rw [deriv_algebraMap]
    change algebraMap F K (d z) = _
    rw [dz]
    rfl
  · intro c
    rw [IsScalarTower.algebraMap_apply E F K, deriv_algebraMap]
    change algebraMap F K (d (algebraMap E F c)) = 0
    rw [dc, map_zero]

end Unified.RationalDirection
