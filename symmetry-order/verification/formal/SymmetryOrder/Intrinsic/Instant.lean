import SymmetryOrder.Intrinsic.LocalChange
import SymmetryOrder.Directional.Conservation
import SymmetryOrder.Directional.View

noncomputable section

open Set MeasureTheory
open scoped Interval

namespace SymmetryOrder.Intrinsic.Precision

open Prediction Rate Rate.Tomography Directional Directional.Response

/-!
# One-time preparation perturbations and complete records

The phase variables need not commute. The map F can depend on the
clock and need not be linear or polynomial. Its internality test
compares substituted field values, independently of the actual path.
-/

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

structure Modulus (J : Set ℝ) (F : ℝ → X → X) : Prop where
  valid : ∀ s ∈ J, ∀ t ∈ J, ∃ w,
    Rates w ∧ ¬ Summable (step w) ∧ Test w [[s,t]] F

section Classical

variable {Ω : Type*} [MeasurableSpace Ω] [MeasurableSpace X] {J : Set ℝ}

structure Lab (Ω X : Type*) [MeasurableSpace Ω] [MeasurableSpace X]
    [NormedAddCommGroup X] [NormedSpace ℝ X] (J : Set ℝ) where
  fields : Ω → ℝ → X
  port : Ω → ℝ → X
  law : ℝ → X → X
  region : OrdConnected J
  response : Modulus J law
  motion : ∀ a, Motion J law (fields a) (port a)
  access : ∀ s ∈ J, Measurable (fun a => fields a s)
  labels : ∀ a b, (∀ s ∈ J, fields a s = fields b s) → a = b

namespace Lab

variable (D : Lab Ω X J)

def closed := ∀ a, ∀ t ∈ J, D.port a t = 0

variable (iso : D.closed)
include iso

theorem distinguishes (s : J) : Function.Injective (fun a => D.fields a s) := by
  intro a b hs
  apply D.labels
  intro t ht
  have sub := D.region.uIcc_subset s.property ht
  obtain ⟨w,r,lo,te⟩ := D.response.valid _ s.property _ ht
  exact isolated r lo te (fun u hu => D.motion a u (sub hu))
    (fun u hu => D.motion b u (sub hu)) (fun u hu => iso a u (sub hu))
    (fun u hu => iso b u (sub hu)) (Subset.refl _) hs

omit iso in
def view (h : D.closed) : View Ω X J where
  snap s a := D.fields a s
  observe s := D.access _ s.property
  inject s := D.distinguishes h s

variable [StandardBorelSpace Ω] [MeasurableSpace.CountablySeparated X]

theorem identifies (s : J) (p q : Measure Ω)
    (h : p.map (fun a => D.fields a s) = q.map (fun a => D.fields a s)) : p = q :=
  (D.view iso).determines s p q h

end Lab
end Classical

section Operator

variable {A B I : Type*} [CStarAlgebra A]
    [Ring B] [StarRing B] [Algebra ℝ B] {j : ℝ → B →⋆ₐ[ℝ] A}

def sector (u : I → X →L[ℝ] A) (U : StarSubalgebra ℝ A) : Submodule ℝ X where
  carrier := {x | ∀ i, u i x ∈ U}
  add_mem' := by
    intro a b ha hb i
    rw [map_add]
    exact U.add_mem (ha i) (hb i)
  zero_mem' := fun i => by rw [map_zero]; exact U.zero_mem
  smul_mem' := by
    intro c a ha i
    rw [map_smul]
    exact U.smul_mem (ha i) c

theorem closed_sector (u : I → X →L[ℝ] A) (U : StarSubalgebra ℝ A)
    (h : IsClosed (U : Set A)) : IsClosed (sector u U : Set X) := by
  change IsClosed {x | ∀ i, u i x ∈ U}
  rw [setOf_forall]
  exact isClosed_iInter fun i => h.preimage (u i).continuous

structure Device (j : ℝ → B →⋆ₐ[ℝ] A) (X : Type*) [NormedAddCommGroup X]
    [NormedSpace ℝ X] (I : Type*) where
  fields : I → X →L[ℝ] A
  phase : ℝ → X
  law : ℝ → X → X
  port : ℝ → X
  response : Modulus univ law
  motion : Motion univ law phase port
  operations : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    ∀ t y, (∀ i, fields i y ∈ U) → ∀ i, fields i (law t y) ∈ U
  access : ∀ s i, fields i (phase s) ∈ (j s).range.topologicalClosure
  generates : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ t i, fields i (phase t) ∈ U) → U = ⊤

namespace Device

variable (M : Device j X I) (iso : ∀ t, M.port t = 0)
include iso

theorem dense (s : ℝ) : (j s).range.topologicalClosure = ⊤ := by
  let U := (j s).range.topologicalClosure
  have cl : IsClosed (U : Set A) := (j s).range.isClosed_topologicalClosure
  apply M.generates U cl
  intro t
  obtain ⟨w,r,lo,te⟩ := M.response.valid s (mem_univ _) t (mem_univ _)
  exact stays r lo (sector M.fields U) (closed_sector _ U cl)
    (fun u _ y hy => M.operations U cl u y hy) te
    (fun u _ => M.motion u (mem_univ u)) (fun u _ => iso u)
    (Subset.refl _) (M.access s)

variable [po : PartialOrder A] [so : StarOrderedRing A]
include po so

theorem identifies (s : ℝ) : determines (j s) :=
  determines_of_dense (j s) (M.dense iso s)

variable [StarModule ℝ B]

theorem reference (s : ℝ) : Survey.Universal (j s) :=
  (Survey.criterion _ cstar).2 (M.identifies iso s)

end Device
end Operator

end SymmetryOrder.Intrinsic.Precision
