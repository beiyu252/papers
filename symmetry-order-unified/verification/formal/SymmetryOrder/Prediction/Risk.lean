import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section

namespace SymmetryOrder.Prediction

/-!
# A contrast between two preparations, tested by quadratic loss

The signal, second moment and cross moment will be built from states or
probabilities. This algebraic lemma needs no maximizers, finite basis,
faithful state or invariant prior. The two channels are separate
optimization problems. In the second, a symmetric predictor is fitted
to the signal before the best remaining contrast is sought.
-/

structure Trial (A : Type*) [AddCommGroup A] where
  signal : A →+ ℝ
  cost : A → ℝ
  cross : A → A → ℝ
  zero : cost 0 = 0
  sum : ∀ x y, cost (x+y) = cost x + cost y + 2 * cross x y
  risk : ∀ x, 2 * signal x - cost x ≤ 1

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

namespace Trial

variable (P : Trial A) (V W : AddSubgroup A)

def gain (x : A) := 2 * P.signal x - P.cost x
def residual (b x : A) := 2 * (P.signal x - P.cross b x) - P.cost x

def sym := sSup (P.gain '' (V : Set A))
def total := P.sym ⊤
def after (b : A) := sSup (P.residual b '' (W : Set A))
def increment := sInf (P.after W '' (V : Set A))
def ord := P.increment V ⊤

theorem gain_zero : P.gain 0 = 0 := by simp [gain,P.zero]

theorem bounded : BddAbove (P.gain '' (V : Set A)) := by
  refine ⟨1,?_⟩
  rintro _ ⟨x,_,rfl⟩
  exact P.risk x

theorem test {x : A} (hx : x ∈ V) : P.gain x ≤ P.sym V :=
  le_csSup (P.bounded V) ⟨x,hx,rfl⟩

theorem sym_le {r : ℝ} (h : ∀ x ∈ V, P.gain x ≤ r) : P.sym V ≤ r := by
  apply csSup_le (Set.Nonempty.image _ ⟨0,V.zero_mem⟩)
  rintro _ ⟨x,hx,rfl⟩
  exact h x hx

theorem range : 0 ≤ P.sym V ∧ P.sym V ≤ 1 := by
  have h := P.test V V.zero_mem
  rw [P.gain_zero] at h
  exact ⟨h,P.sym_le V (fun x _ => P.risk x)⟩

theorem nested (h : V ≤ W) : P.sym V ≤ P.sym W :=
  P.sym_le V fun _ hx => P.test W (h hx)

theorem residual_gain (b x : A) : P.residual b x + P.gain b = P.gain (b+x) := by
  rw [residual,gain,gain,map_add,P.sum]
  ring

/-- The inner optimization is over a translated copy of W. -/
theorem best_residual {b : A} (hb : b ∈ W) : P.after W b + P.gain b = P.sym W := by
  have hu : ∀ x ∈ W, P.residual b x ≤ P.sym W - P.gain b := by
    intro x hx
    rw [le_sub_iff_add_le,P.residual_gain]
    exact P.test W (W.add_mem hb hx)
  have hB : BddAbove (P.residual b '' (W : Set A)) := by
    refine ⟨P.sym W - P.gain b,?_⟩
    rintro _ ⟨x,hx,rfl⟩
    exact hu x hx
  apply le_antisymm
  · rw [← le_sub_iff_add_le]
    apply csSup_le (Set.Nonempty.image _ ⟨0,W.zero_mem⟩)
    rintro _ ⟨x,hx,rfl⟩
    exact hu x hx
  · apply P.sym_le
    intro x hx
    have hh : P.residual b (x-b) ≤ P.after W b :=
      le_csSup hB ⟨x-b,W.sub_mem hx hb,rfl⟩
    have he := P.residual_gain b (x-b)
    rw [add_sub_cancel] at he
    rw [← he]
    exact add_le_add_right hh _

/-- An identity between two independent optima. -/
theorem split (h : V ≤ W) : P.sym V + P.increment V W = P.sym W := by
  have hl : ∀ b ∈ V, P.sym W - P.sym V ≤ P.after W b := by
    intro b hb
    linarith [P.best_residual W (h hb),P.test V hb]
  have hB : BddBelow (P.after W '' (V : Set A)) := by
    refine ⟨P.sym W - P.sym V,?_⟩
    rintro _ ⟨b,hb,rfl⟩
    exact hl b hb
  apply le_antisymm
  · rw [← le_sub_iff_add_le]
    apply P.sym_le
    intro b hb
    have hi : P.increment V W ≤ P.after W b := csInf_le hB ⟨b,hb,rfl⟩
    linarith [P.best_residual W (h hb)]
  · rw [← sub_le_iff_le_add']
    apply le_csInf (Set.Nonempty.image _ ⟨0,V.zero_mem⟩)
    rintro _ ⟨b,hb,rfl⟩
    exact hl b hb

theorem decompose : P.sym V + P.ord V = P.total := P.split V ⊤ le_top

theorem unit : 0 ≤ P.sym V ∧ 0 ≤ P.ord V ∧ P.sym V + P.ord V ≤ 1 := by
  have h := P.decompose V
  refine ⟨(P.range V).1,?_,h.le.trans (P.range ⊤).2⟩
  have hh : P.sym V ≤ P.total := P.nested V ⊤ le_top
  linarith

theorem scale (h : V ≤ W) :
    0 ≤ P.increment V W ∧ P.sym W = P.sym V + P.increment V W ∧
    P.ord V = P.ord W + P.increment V W := by
  have hs := P.split V W h
  exact ⟨by linarith [P.nested V W h],hs.symm,by linarith [P.decompose V,P.decompose W]⟩

theorem chain (U : AddSubgroup A) (h : U ≤ V) (k : V ≤ W) :
    P.increment U W = P.increment U V + P.increment V W := by
  linarith [P.split U W (h.trans k),P.split U V h,P.split V W k]

theorem witness {x : A} (hx : x ∈ V) (h : ∀ y ∈ V, P.gain y ≤ P.gain x) :
    P.sym V = P.gain x := le_antisymm (P.sym_le V h) (P.test V hx)

theorem universal (x : A) : P.gain x ≤ P.total := P.test ⊤ (by trivial)

theorem processing (Q : Trial B) (f : B → A) (l : ∀ b, P.signal (f b) = Q.signal b)
    (q : ∀ b, P.cost (f b) ≤ Q.cost b) : Q.total ≤ P.total := by
  apply Q.sym_le
  intro b _
  have h := P.universal (f b)
  rw [gain,l] at h
  unfold gain
  linarith [q b]

theorem conserved (Q : Trial B) (U : AddSubgroup B) (f : B → A) (g : A → B)
    (l : ∀ b, P.signal (f b) = Q.signal b) (q : ∀ b, P.cost (f b) ≤ Q.cost b)
    (l' : ∀ a, Q.signal (g a) = P.signal a) (q' : ∀ a, Q.cost (g a) ≤ P.cost a) :
    P.sym V + P.ord V = Q.sym U + Q.ord U := by
  rw [P.decompose,Q.decompose]
  exact le_antisymm (Q.processing P g l' q') (P.processing Q f l q)

theorem loss (Q : Trial B) (f : B → A) (l : ∀ b, P.signal (f b) = Q.signal b)
    (q : ∀ b, P.cost (f b) ≤ Q.cost b) (b : B) :
    0 ≤ P.total - P.gain (f b) ∧ 0 ≤ Q.cost b - P.cost (f b) ∧
    P.total - Q.gain b = (P.total - P.gain (f b)) + (Q.cost b - P.cost (f b)) := by
  refine ⟨sub_nonneg.mpr (P.universal _),sub_nonneg.mpr (q _),?_⟩
  rw [gain,gain,l]
  ring

end Trial

end SymmetryOrder.Prediction
