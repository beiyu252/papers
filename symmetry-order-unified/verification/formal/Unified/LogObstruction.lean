import Unified.BranchNorm
import Unified.DifferentialFields

/-!
An exact differential dh cannot be a constant linear combination of
logarithmic differentials on a finite cover of the h-line unless dh = 0.
The derivation is first normalized to send h to 1.
-/
noncomputable section
namespace Unified.LogObstruction

open Polynomial IntermediateField Finset DiffField

variable {E K : Type} [Field E] [Field K] [Algebra E K] [CharZero E]
  {ι : Type} [Fintype ι]

theorem normalized (D : Derivation ℤ K K) (h : K)
    (hd : ∀ c : E, D (algebraMap E K c) = 0)
    (ht : Transcendental E h) [FiniteDimensional E⟮h⟯ K] (hh : D h = 1)
    (c : ι → E) (y : ι → K)
    (he : (1 : K) = ∑ i, algebraMap E K (c i) * (D (y i) / y i)) : False := by
  let F := E⟮h⟯
  have hs : Stable D F := by
    apply stable_generated D hd
    rintro _ rfl
    rw [hh]
    exact one_mem _
  letI : Differential K := ⟨D⟩
  letI : Differential F := ⟨restrictD D F hs⟩
  letI : DifferentialAlgebra F K := ⟨fun _ => rfl⟩
  have hF : algebraMap F K 1 = ∑ i, algebraMap F K (algebraMap E F (c i)) *
      Differential.logDeriv (y i) := by
    rw [map_one]
    exact he
  obtain ⟨n,u,hn,hu⟩ := BranchNorm.descent 1 (fun i => algebraMap E F (c i)) y hF
  have eq := congrArg (algebraMap F K) hu
  simp only [map_mul, map_natCast, mul_one, map_sum,
    ← Differential.logDeriv_algebraMap, ← IsScalarTower.algebraMap_apply E F K] at eq
  apply AtInfinity.excludes_constant ht (show D h ≠ 0 by rw [hh]; exact one_ne_zero)
    (n : E) (Nat.cast_ne_zero.mpr hn)
  rw [hh, mul_one, map_natCast, eq]
  exact AtInfinity.sum_terms univ c (fun i => D (u i : K) / (u i : K))
    (fun i => by rw [← hh]; exact AtInfinity.rat_log D hd ht (u i).2)

theorem no_primitive (D : Derivation ℤ K K) (h : K)
    (hd : ∀ c : E, D (algebraMap E K c) = 0)
    (ht : Transcendental E h) [FiniteDimensional E⟮h⟯ K]
    (c : ι → E) (y : ι → K)
    (he : D h = ∑ i, algebraMap E K (c i) * (D (y i) / y i)) : D h = 0 := by
  by_contra hn
  let T := (D h)⁻¹ • D
  have th : T h = 1 := inv_mul_cancel₀ hn
  apply normalized T h (fun a => by simp [T,hd]) ht th c y
  calc
    (1 : K) = (D h)⁻¹ * D h := (inv_mul_cancel₀ hn).symm
    _ = (D h)⁻¹ * ∑ i, algebraMap E K (c i) * (D (y i) / y i) :=
      congrArg ((D h)⁻¹ * ·) he
    _ = _ := by
      rw [mul_sum]
      apply sum_congr rfl
      intro i _
      change _ = _ * ((D h)⁻¹ * D (y i) / y i)
      ring

end Unified.LogObstruction
