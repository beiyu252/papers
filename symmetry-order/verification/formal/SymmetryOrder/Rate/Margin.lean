import Mathlib.Analysis.Convex.Cone.Extension
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

noncomputable section

namespace SymmetryOrder.Rate.Margin

/-!
# A separating functional with a prescribed gap

A real order-unit space is enough. No topology, dual compactness,
or attainment of a best approximation is required. The two copies
encode a pair of preparations agreeing on a subspace U.
-/

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def window (C : ConvexCone ℝ V) (e a : V) (r : ℝ) :=
  r • e + a ∈ C ∧ r • e - a ∈ C

structure UnitOrder (C : ConvexCone ℝ V) (e : V) : Prop where
  zero : (0 : V) ∈ C
  scalar : ∀ t : ℝ, t • e ∈ C → 0 ≤ t
  bounded : ∀ x y : V, ∃ c : ℝ, c • e + x ∈ C ∧ c • e + y ∈ C

variable (C : ConvexCone ℝ V) (e a : V) (U : Submodule ℝ V) (r : ℝ)

def constraint : ConvexCone ℝ (V × V) where
  carrier := {z | ∃ (t : ℝ) (b : V), b ∈ U ∧
    z.1 + ((t*r) • e + (t • a - b)) ∈ C ∧ z.2 + ((t*r) • e - (t • a - b)) ∈ C}
  smul_mem' := by
    rintro u hu z ⟨t,b,hb,h,k⟩
    refine ⟨u*t,u • b,U.smul_mem u hb,?_,?_⟩
    · convert C.smul_mem hu h using 1
      simp only [Prod.smul_fst]
      module
    · convert C.smul_mem hu k using 1
      simp only [Prod.smul_snd]
      module
  add_mem' := by
    rintro x ⟨t,b,hb,h,k⟩ y ⟨u,c,hc,l,m⟩
    refine ⟨t+u,b+c,U.add_mem hb hc,?_,?_⟩
    · convert C.add_mem h l using 1
      simp only [Prod.fst_add]
      module
    · convert C.add_mem k m using 1
      simp only [Prod.snd_add]
      module

theorem embedded {x y : V} (h : x ∈ C) (k : y ∈ C) :
    (x,y) ∈ constraint C e a U r := by
  refine ⟨0,0,U.zero_mem,?_,?_⟩
  · simpa using h
  · simpa using k

variable {C e a U r}

theorem diagonal (ord : UnitOrder C e) (hr : 0 ≤ r)
    (bound : ∀ b ∈ U, ∀ s, window C e (a-b) s → r ≤ s)
    {c : ℝ} (hc : c • (e,e) ∈ constraint C e a U r) : 0 ≤ c := by
  obtain ⟨t,b,hb,h,k⟩ := hc
  simp only [Prod.smul_fst,Prod.smul_snd] at h k
  have plus : (2*(c+t*r)) • e ∈ C := by
    convert C.add_mem h k using 1
    module
  by_contra! cn
  have tp : 0 < t := by
    by_contra! tn
    linarith [ord.scalar _ plus,mul_nonpos_of_nonpos_of_nonneg tn hr]
  have s := bound (t⁻¹ • b) (U.smul_mem _ hb) (t⁻¹*(c+t*r))
  have eq : t⁻¹ • (t • a) = a := inv_smul_smul₀ tp.ne' _
  have lo := C.smul_mem (inv_pos.mpr tp) h
  have hi := C.smul_mem (inv_pos.mpr tp) k
  simp only [smul_add,smul_sub,eq] at lo hi
  have z : r ≤ t⁻¹*(c+t*r) := by
    apply s
    constructor
    · convert lo using 1
      module
    · convert hi using 1
      module
  have w := (le_inv_mul_iff₀ tp).mp z
  linarith

theorem witness (ord : UnitOrder C e) (hr : 0 ≤ r)
    (bound : ∀ b ∈ U, ∀ s, window C e (a-b) s → r ≤ s) :
    ∃ f : V × V →ₗ[ℝ] ℝ, f (e,e) = 1 ∧
      ∀ z ∈ constraint C e a U r, 0 ≤ f z := by
  have hu : (e,e) ≠ (0 : V × V) := by
    intro h
    have he : e = 0 := congrArg Prod.fst h
    have hn := ord.scalar (-1) (by simpa [he] using ord.zero)
    linarith
  let f := LinearPMap.mkSpanSingleton (K := ℝ) (e,e) (1:ℝ) hu
  have hn : ∀ x : f.domain, (x : V × V) ∈ constraint C e a U r → 0 ≤ f x := by
    rintro ⟨x,hx⟩
    obtain ⟨t,rfl⟩ := Submodule.mem_span_singleton.mp hx
    intro h
    have hh := diagonal ord hr bound h
    dsimp only [f,LinearPMap.mkSpanSingleton]
    rw [LinearPMap.mkSpanSingleton'_apply,smul_eq_mul,mul_one]
    exact hh
  have hd : ∀ y : V × V, ∃ x : f.domain, (x : V × V) + y ∈ constraint C e a U r := by
    rintro ⟨x,y⟩
    obtain ⟨c,h,k⟩ := ord.bounded x y
    exact ⟨⟨c • (e,e),Submodule.mem_span_singleton.mpr ⟨c,rfl⟩⟩,embedded _ _ _ _ _ h k⟩
  obtain ⟨g,he,hg⟩ := riesz_extension _ f hn hd
  exact ⟨g,(he ⟨(e,e),Submodule.mem_span_singleton_self _⟩).trans
    (LinearPMap.mkSpanSingleton_apply ℝ hu 1),hg⟩

end SymmetryOrder.Rate.Margin
