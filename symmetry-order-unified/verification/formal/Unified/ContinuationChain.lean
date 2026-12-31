import Unified.ConvexLift

/-!
Finite chains of analytic elements in the original base coordinate.
A chain records the logarithms, with labels. Reversal, concatenation
and translation by the same integer periods are explicit operations.
-/
noncomputable section
namespace Unified.Monodromy

open Set Filter Topology BranchModel LogPeriods

variable {I : Type}

def Reg (P : I → Curve) (z : ℂ) : Prop := ∀ i, Regular (P i) z
def Root (P : I → Curve) (z : ℂ) (l : I → ℂ) : Prop :=
  ∀ i, atPoint (P i) z (Complex.exp (l i)) = 0

def logs (L : I → ℂ → ℂ) (s : ℂ) (i : I) := L i s

def vals (b : I → ℂ) (i : I) := Complex.exp (b i)

def translate (n : I → ℤ) (b : I → ℂ) (i : I) := b i + n i * period

inductive Chain (P : I → Curve) : ℂ → (I → ℂ) → ℂ → (I → ℂ) → Prop
  | refl (z l) : Chain P z l z l
  | chart {U : Set ℂ} {z w : ℂ} (ho : IsOpen U) (hc : IsPreconnected U)
      (hz : z ∈ U) (hw : w ∈ U) (hr : ∀ u ∈ U, Reg P u)
      (L : I → ℂ → ℂ) (hl : ∀ i, LogSection (P i) id U (L i)) :
      Chain P z (logs L z) w (logs L w)
  | trans {z u w : ℂ} {b l m : I → ℂ} :
      Chain P z b u l → Chain P u l w m → Chain P z b w m

variable {P : I → Curve} {z w : ℂ} {l m : I → ℂ}

theorem Chain.symm (h : Chain P z l w m) : Chain P w m z l := by
  induction h with
  | refl => exact .refl _ _
  | chart ho hc hz hw hr L hl => exact .chart ho hc hw hz hr L hl
  | trans _ _ h e => exact e.trans h

theorem Chain.shift (h : Chain P z l w m) (n : I → ℤ) :
    Chain P z (translate n l) w (translate n m) := by
  induction h with
  | refl => exact .refl _ _
  | chart ho hc hz hw hr L hl =>
    exact .chart ho hc hz hw hr (fun i s => L i s + n i * period)
      fun i => (hl i).shift (n i)
  | trans _ _ h e => exact h.trans e

theorem Chain.target (h : Chain P z l w m) (hz : Root P z l) : Root P w m := by
  induction h with
  | refl => exact hz
  | chart _ _ _ hw _ L hl => exact fun i => (hl i).root _ hw
  | trans _ _ h e => exact e (h hz)

def Returns (P : I → Curve) (z : ℂ) (l : I → ℂ) (n : I → ℤ) : Prop :=
  Chain P z l z (translate n l)

variable [Fintype I]

def Annihilates (P : I → Curve) (z : ℂ) (l : I → ℂ) (k : I → ℤ) : Prop :=
  ∀ n : I → ℤ, Returns P z l n → ∑ i, k i * n i = 0

theorem agree_height {k : I → ℤ} {a : ℂ} {b : I → ℂ}
    (hk : Annihilates P a b k) (h : Chain P a b z l) (e : Chain P a b z m)
    (eq : vals l = vals m) : ∑ i, (k i : ℂ) * l i = ∑ i, (k i : ℂ) * m i := by
  choose n hn using fun i => Complex.exp_eq_exp_iff_exists_int.mp (congrFun eq i)
  have rel : l = translate n m := funext hn
  have ret : Returns P a b n := by
    rw [rel] at h
    exact h.trans (e.symm.shift n)
  have dot : ∑ i, (k i : ℂ) * n i = 0 := by exact_mod_cast hk n ret
  simp only [rel,translate,mul_add,Finset.sum_add_distrib,← mul_assoc,← Finset.sum_mul,dot,
    zero_mul,add_zero]

end Unified.Monodromy
