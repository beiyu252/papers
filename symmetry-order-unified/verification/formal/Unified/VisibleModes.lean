import Unified.RadialFrame

/-!
Complete the two plane coordinates to a basis. The remaining directions are adjusted to have unit response under the chosen linear form.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
abbrev Coord (n : ℕ) := (ℝ × ℝ) × (Fin n → ℝ)

variable {E : Type} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E]
    {n : ℕ} {P Q : E}

def pairMap (P Q : E) : ℝ × ℝ →ₗ[ℝ] E where
  toFun z := z.1 • P + z.2 • Q
  map_add' x y := by simp only [Prod.fst_add,Prod.snd_add,add_smul]; abel
  map_smul' r x := by simp [smul_add,smul_smul]

omit [FiniteDimensional ℝ E] in
theorem pair_inj (h : ∀ u v : ℝ, u • P + v • Q = 0 → u = 0 ∧ v = 0) :
    Function.Injective (pairMap P Q) := by
  apply (injective_iff_map_eq_zero _).mpr
  rintro ⟨u,v⟩ e
  exact Prod.ext (h u v e).1 (h u v e).2

theorem complement (hd : finrank ℝ E = 2 + n) {U : ℝ × ℝ →ₗ[ℝ] E}
    (inj : Function.Injective U) :
    ∃ D : Coord n →ₗ[ℝ] E, Function.Injective D ∧ ∀ x, D (x,0) = U x := by
  obtain ⟨A,e⟩ := LinearMap.exists_leftInverse_of_injective U (LinearMap.ker_eq_bot.mpr inj)
  have l (x) : A (U x) = x := LinearMap.congr_fun e _
  have r : LinearMap.range A = ⊤ := LinearMap.range_eq_top.mpr (fun x => ⟨U x,l x⟩)
  have h := A.finrank_range_add_finrank_ker
  rw [r,finrank_top,finrank_prod,finrank_self,one_add_one_eq_two,hd] at h
  let T : (Fin n → ℝ) ≃ₗ[ℝ] LinearMap.ker A :=
    LinearEquiv.ofFinrankEq _ _ ((finrank_fin_fun ℝ).trans (Nat.add_left_cancel h).symm)
  let B := (LinearMap.ker A).subtype.comp T.toLinearMap
  refine ⟨U.coprod B,?_,fun x => by simp⟩
  apply (injective_iff_map_eq_zero _).mpr
  rintro ⟨x,v⟩ q
  change U x + (T v).val = 0 at q
  have a := congrArg A q
  rw [map_add,l,show A (T v).val = 0 from (T v).property,add_zero,map_zero] at a
  subst x
  rw [map_zero,zero_add] at q
  exact Prod.ext rfl (T.injective (by change T v = T 0; rw [map_zero]; exact Subtype.ext q))

end

section
variable {E : Type} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E]
    {n : ℕ} {P Q : E}

structure Lift (P Q : E) (n : ℕ) (l : E →ₗ[ℝ] ℝ) (D : Coord n →ₗ[ℝ] E) : Prop where
  inj : Function.Injective D
  pair : ∀ x y, D ((x,y),0) = x • P + y • Q
  visible : ∀ z, l (D (0,z)) = ∑ i, z i

theorem tilted (hd : finrank ℝ E = 2 + n)
    (free : ∀ u v : ℝ, u • P + v • Q = 0 → u = 0 ∧ v = 0)
    {l : E →ₗ[ℝ] ℝ} (nz : l P ≠ 0) :
    ∃ D, Lift P Q n l D := by
  obtain ⟨B,inj,pair⟩ := complement hd (pair_inj free)
  let s : (Fin n → ℝ) →ₗ[ℝ] ℝ := ∑ i, LinearMap.proj i
  let m : (Fin n → ℝ) →ₗ[ℝ] ℝ :=
    (l P)⁻¹ • (s - l.comp (B.comp (LinearMap.inr _ _ _)))
  let D := B + (m.comp (LinearMap.snd ℝ (ℝ × ℝ) (Fin n → ℝ))).smulRight P
  have applyD (p : Coord n) : D p = B p + m p.2 • P := rfl
  refine ⟨D,?_,?_,?_⟩
  · apply (injective_iff_map_eq_zero _).mpr
    intro p e
    have v (x : ℝ) : B ((x,0),0) = x • P := by
      rw [pair]; change x • P + (0:ℝ) • Q = x • P; simp
    rw [applyD,← v,← map_add,← B.map_zero] at e
    have hz := congrArg Prod.snd (inj e)
    change p.2 + 0 = 0 at hz
    rw [add_zero] at hz
    rw [hz,map_zero] at e
    have e' : p + 0 = 0 := inj e
    rwa [add_zero] at e'
  · intro x y
    rw [applyD,pair]
    change x • P + y • Q + m 0 • P = _
    rw [map_zero,zero_smul,add_zero]
  · intro z
    rw [applyD,map_add,map_smul,smul_eq_mul]
    have sm : s z = ∑ i, z i := by simp [s,LinearMap.sum_apply]
    change l (B (0,z)) + ((l P)⁻¹ * (s z - l (B (0,z)))) * l P = _
    rw [sm]
    field_simp
    ring

end

end Unified.SharpSamples
