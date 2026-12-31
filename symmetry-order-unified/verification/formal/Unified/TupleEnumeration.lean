import Unified.ReachableTuples

/-!
Enumerating the accessible tuples on a convex parameter domain.
Continuation is injective by uniqueness of the roots in reverse.
Repeating the argument from the other endpoint gives surjectivity.
-/
noncomputable section
namespace Unified.Monodromy

open Set Filter Topology BranchModel

variable {I : Type} [Fintype I]

structure Origin (P : I → Curve) (a : ℂ) (b : I → ℂ) : Prop where
  good : Good P
  reg : Reg P a
  root : Root P a b

structure Region (P : I → Curve) (Z : ℂ → ℂ) (U : Set ℂ) : Prop where
  op : IsOpen U
  cv : Convex ℝ U
  hol : AnalyticOnNhd ℂ Z U
  reg : ∀ s ∈ U, Reg P (Z s)

abbrev Labels (P : I → Curve) (a : ℂ) (b : I → ℂ) (z : ℂ) := ↥(tuples P a b z)

structure Frame (P : I → Curve) (a : ℂ) (b : I → ℂ)
    (Z : ℂ → ℂ) (U : Set ℂ) (s : ℂ) (L : Labels P a b (Z s) → I → ℂ → ℂ) : Prop where
  sec : ∀ j i, LogSection (P i) Z U (L j i)
  initial : ∀ j, Chain P a b (Z s) (logs (L j) s)
  value : ∀ j, vals (logs (L j) s) = j.val

variable {P : I → Curve} {a s t : ℂ} {b : I → ℂ}
    {Z : ℂ → ℂ} {U : Set ℂ} {L : Labels P a b (Z s) → I → ℂ → ℂ}

theorem Region.frame (r : Region P Z U) (o : Origin P a b) (hs : s ∈ U) :
    ∃ L, Frame P a b Z U s L := by
  choose l h e using fun j : Labels P a b (Z s) => (mem_tuples o.root (r.reg _ hs)).mp j.2
  choose L sec eq using fun j i => lift_convex r.op r.cv hs r.hol
    (fun _ h => r.reg _ h i) ((h j).target o.root i)
  have hl (j) : logs (L j) s = l j := funext (eq j)
  exact ⟨L,sec,fun j => by rw [hl]; exact h j,fun j => by rw [hl]; exact e j⟩

theorem Frame.reached (f : Frame P a b Z U s L) (r : Region P Z U) (o : Origin P a b)
    (hs : s ∈ U) (ht : t ∈ U) (j) : Chain P a b (Z t) (logs (L j) t) :=
  (f.initial j).trans (along (L := L j) o.good r.op r.cv.isPreconnected
    (fun _ h => (r.hol _ h).continuousAt) r.reg
    (fun i _ h => ((f.sec j i).hol _ h).continuousAt)
    (fun _ h i => (f.sec j i).root _ h) hs ht)

def Frame.atLabel (f : Frame P a b Z U s L) (r : Region P Z U) (o : Origin P a b)
    (hs : s ∈ U) (ht : t ∈ U) (j : Labels P a b (Z s)) : Labels P a b (Z t) :=
  ⟨_,(mem_tuples o.root (r.reg _ ht)).mpr ⟨_,f.reached r o hs ht j,rfl⟩⟩

theorem Frame.inj (f : Frame P a b Z U s L) (r : Region P Z U) (o : Origin P a b)
    (hs : s ∈ U) (ht : t ∈ U) : Function.Injective (f.atLabel r o hs ht) := by
  intro j k e
  have ev : vals (logs (L j) t) = vals (logs (L k) t) := congrArg Subtype.val e
  apply Subtype.ext
  rw [← f.value j,← f.value k]
  exact funext fun i => (f.sec j i).exp_common (f.sec k i) r.op r.cv.isPreconnected ht
    (r.reg t ht i) (r.hol t ht).continuousAt (congrFun ev i) _ hs

theorem Frame.bij (f : Frame P a b Z U s L) (r : Region P Z U) (o : Origin P a b)
    (hs : s ∈ U) (ht : t ∈ U) : Function.Bijective (f.atLabel r o hs ht) := by
  obtain ⟨M,g⟩ := r.frame o ht
  exact (Fintype.bijective_iff_injective_and_card _).mpr ⟨f.inj r o hs ht,
    le_antisymm (Fintype.card_le_of_injective _ (f.inj r o hs ht))
      (Fintype.card_le_of_injective _ (g.inj r o ht hs))⟩

end Unified.Monodromy
