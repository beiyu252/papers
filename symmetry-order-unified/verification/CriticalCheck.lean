import Unified.PaperCritical
import Unified.PaperWindow

/-!
## 有界窗口与两个具体维数 · Bounded windows and two dimensions (§§21, 35)

构建后在 verification/formal 下运行。
After building, run from verification/formal.

    lake env lean -DwarningAsError=true ../CriticalCheck.lean

先固定一条轨道，证明无限次命中的充要条件。再检验有限采样。给定二维生成元后，在单位时间的每个五分段
各选一个时刻，五次等读数保证等谱。四次则有一整组开放窗口失效。
三维的相应最小数为十。

First fix an orbit and prove two equivalences for infinite hits.
For a given two-dimensional generator choose one time in each fifth of
the unit interval. Only the samples need be valid. Five equal readings
suffice. With four readings a whole box can fail. The corresponding
minimum in dimension three is ten.
-/

noncomputable section
open Set Module Matrix SymmetryOrderLaw Unified Unified.Contact Unified.Window
open scoped ComplexOrder Matrix.Norms.Operator

namespace CriticalCheck

section
variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
    {L : End ℝ (Mat I)} {A : ℝ → Mat I} {J : Set ℝ}

/-- On an infinite bounded interval, infinitely many hits at a given
level are equivalent to that reading everywhere in the interval and
also to a unique global rigid solution with that same reading. -/
theorem bounded (d : Solves L A J) (bd : Bornology.IsBounded J)
    (many : J.Infinite) (c : ℝ) :
    ((J ∩ Fiber A c).Infinite ↔ ∀ t ∈ J, Reading (A t) c) ∧
    ((J ∩ Fiber A c).Infinite ↔
      ∃! B, Follows L B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B) := by
  have extend (hits : (J ∩ Fiber A c).Infinite) :=
    Paper.T39_bounded d inter_subset_left (bd.subset inter_subset_left) hits
      (fun _ ht => ht.2)
  have fill (r : ∀ t ∈ J, Reading (A t) c) : (J ∩ Fiber A c).Infinite :=
    many.mono (fun t ht => ⟨ht,r t ht⟩)
  have restrict (h : ∃! B, Follows L B ∧ EqOn A B J ∧
      (∀ t, Reading (B t) c) ∧ Rigid B) : ∀ t ∈ J, Reading (A t) c := by
    obtain ⟨B,⟨_,eq,read,_⟩,_⟩ := h
    intro t ht
    rw [eq ht]
    exact read t
  exact ⟨⟨fun h => restrict (extend h),fill⟩,⟨extend,fun h => fill (restrict h)⟩⟩

/-- No level needs to be specified before testing the orbit. -/
theorem rigid_iff_many (d : Solves L A J) (bd : Bornology.IsBounded J)
    (many : J.Infinite) :
    (∃! B, Follows L B ∧ EqOn A B J ∧ Rigid B) ↔ ∃ c, (J ∩ Fiber A c).Infinite := by
  constructor
  · rintro ⟨B,⟨_,eq,r⟩,_⟩
    refine ⟨_,(bounded d bd many (entropyRead (B 0) (r.choose 0))).1.mpr ?_⟩
    intro t ht
    rw [eq ht]
    exact constant_of_rigid r 0 t
  · rintro ⟨c,hits⟩
    obtain ⟨B,⟨ode,eq,_,r⟩,_⟩ := (bounded d bd many c).2.mp hits
    obtain ⟨s,hs⟩ := many.nonempty
    refine ⟨B,⟨ode,eq,r⟩,?_⟩
    rintro C ⟨dC,matchC,_⟩
    exact unique_at dC ode ((matchC hs).symm.trans (eq hs))

end

abbrev Qubit := Mat (Fin 2)

def slot (j : Fin 5) : Set ℝ := Ioo (j.val / (5:ℝ)) ((j.val + 1 : ℝ) / 5)

theorem five (L : End ℝ Qubit) :
    ∃ t : Fin 5 → ℝ, StrictMono t ∧ (∀ j, t j ∈ slot j) ∧
      ∀ (A : ℝ → Qubit) (c : ℝ), Solves L A (Icc 0 1) →
        (∀ j, Reading (A (t j)) c) →
        ∃! B, Follows L B ∧ EqOn A B (Icc 0 1) ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  have size : Fintype.card (Fin 2) ^ 2 < 5 := by simp
  have good := (Paper.T70_extension (I := Fin 2) (by simp) (show (0:ℝ) < 1 by norm_num)
    (fun _ => True) (fun _ _ _ => trivial)).mpr size
  have opens (j : Fin 5) : IsOpen (slot j) ∧ (slot j).Nonempty ∧ slot j ⊆ Ioo (0:ℝ) 1 := by
    have h : (j.val : ℝ) + 1 ≤ 5 := by exact_mod_cast Nat.succ_le_of_lt j.isLt
    refine ⟨isOpen_Ioo,nonempty_Ioo.mpr (by linarith),?_⟩
    exact Ioo_subset_Ioo (by positivity) (by linarith)
  obtain ⟨t,mem,win⟩ := good L slot opens
  refine ⟨t,?_,mem,fun A c d => win A c d (fun _ _ => trivial)⟩
  intro i j hij
  have h : (i.val : ℝ) + 1 ≤ j.val := by
    exact_mod_cast Nat.succ_le_of_lt (show i.val < j.val from hij)
  exact lt_trans (mem i).2 (lt_of_le_of_lt (by linarith) (mem j).1)

theorem four :
    ∃ (L : End ℝ Qubit) (U : Fin 4 → Set ℝ),
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ U j ⊆ Ioo 0 1) ∧
      ∀ t : Fin 4 → ℝ, (∀ j, t j ∈ U j) →
        ∃ (A : ℝ → Qubit) (c : ℝ), Solves L A (Icc 0 1) ∧
          (∀ s ∈ Icc (0:ℝ) 1, State (A s) ∧ (A s).PosDef) ∧
          (∀ j, Reading (A (t j)) c) ∧ ∃ s ∈ Ioo (0:ℝ) 1, ¬ Reading (A s) c := by
  obtain ⟨L,h⟩ := Paper.T68 (I := Fin 2) (by simp) (show (0:ℝ) < 1 by norm_num)
  obtain ⟨U,o,w⟩ := h 4 (by simp)
  refine ⟨L,U,o,fun t m => ?_⟩
  obtain ⟨A,c,d,v,e,no⟩ := w t m
  exact ⟨A,c,d,v,e,(no c).2⟩

theorem ten : IsLeast {m | Incidence.Adequate (Fin 3) m} 10 := by
  simpa using Paper.T69_minimum (Fin 3)

#print axioms bounded
#print axioms rigid_iff_many
#print axioms five
#print axioms four
#print axioms ten
end CriticalCheck
