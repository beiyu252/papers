import Unified.SharpSampling

/-!
Sharp thresholds for a given generator. The quantifier over L precedes
the choice of sample times. A nonempty open set of failures already
exists when positivity is required on the whole prescribed interval.
-/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped ComplexOrder Matrix.Norms.Operator
open SharpSamples Incidence MeasureTheory

variable {I : Type} [Fintype I] [DecidableEq I] {a b : ℝ} {m : ℕ}

theorem T68 [Nonempty I] (hd : 2 ≤ Fintype.card I) (lt : a < b) :
    ∃ L : End ℝ (Mat I), ∀ m : ℕ, m ≤ Fintype.card I ^ 2 →
      ∃ U : Fin m → Set ℝ,
        (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ U i ⊆ Ioo a b) ∧
        ∀ t : Fin m → ℝ, (∀ i, t i ∈ U i) →
          ∃ (A : ℝ → Mat I) (c : ℝ), Solves L A (Icc a b) ∧
            (∀ s ∈ Icc a b, State (A s) ∧ (A s).PosDef) ∧
            (∀ j, Reading (A (t j)) c) ∧
            ∀ r, (Icc a b ∩ Fiber A r).Finite ∧ ∃ s ∈ Ioo a b, ¬ Reading (A s) r := by
  obtain ⟨L,h⟩ := critical_windows hd lt
  refine ⟨L,fun m hm => ?_⟩
  obtain ⟨U,v,e⟩ := h m hm
  exact ⟨U,v,fun t ht => (e t ht).window lt⟩

theorem T69 (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (m : ℕ) :
    (Adequate I m ↔ Fintype.card I ^ 2 < m) ∧
    ((∀ L : End ℝ (Mat I), volume (BadFor L (Fin m)) = 0) ↔ Fintype.card I ^ 2 < m) :=
  ⟨sharp_all I m,volume_all I m⟩

theorem T69_minimum (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] :
    IsLeast {m | Adequate I m} (Fintype.card I ^ 2 + 1) :=
  ⟨adequate,fun m h => (sharp_all I m).mp h⟩

theorem T70 [Nonempty I] (hd : 2 ≤ Fintype.card I) (lt : a < b) :
    WindowAdequate I a b m ↔ Fintype.card I ^ 2 < m :=
  sharp_window hd lt

theorem T70_one (hd : Fintype.card I = 1) (hm : 0 < m) :
    WindowAdequate I a b m :=
  one_window hd hm


/-- Any window condition that admits all full-rank states has the
same sharp count, even for the stronger conclusion on the whole line. -/
theorem T70_extension [Nonempty I] (hd : 2 ≤ Fintype.card I) (lt : a < b)
    (P : Mat I → Prop) (full : ∀ X : Mat I, State X → X.PosDef → P X) :
    (∀ (L : End ℝ (Mat I)) (U : Fin m → Set ℝ),
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ U j ⊆ Ioo a b) →
      ∃ t : Fin m → ℝ, (∀ j, t j ∈ U j) ∧ ∀ (A : ℝ → Mat I) (c : ℝ),
        Solves L A (Icc a b) → (∀ s ∈ Icc a b, P (A s)) →
        (∀ j, Reading (A (t j)) c) →
        ∃! B, Follows L B ∧ EqOn A B (Icc a b) ∧ (∀ s, Reading (B s) c) ∧ Rigid B) ↔
      Fintype.card I ^ 2 < m := by
  constructor
  · intro h
    apply (T70 (m:=m) hd lt).mp
    intro L U o
    obtain ⟨t,mem,w⟩ := h L U o
    refine ⟨t,mem,fun A c d v r s hs => ?_⟩
    obtain ⟨B,⟨_,eq,all,_⟩,_⟩ := w A c d (fun x hx => full _ (v x hx).1 (v x hx).2) r
    rw [eq hs]
    exact all s
  · intro size L U o
    have h := ((T69 I m).1).mpr size
    obtain ⟨t,mem,w⟩ := h.2 L U (fun j => (o j).1) (fun j => (o j).2.1)
    haveI : Nonempty (Fin m) := ⟨⟨0,(Nat.zero_le _).trans_lt size⟩⟩
    exact ⟨t,mem,fun _ _ d _ r => fixed_window w d
      (fun j => Ioo_subset_Icc_self ((o j).2.2 (mem j))) r⟩

/-- Semidefinite states throughout the given closed interval. -/
theorem T70_states [Nonempty I] (hd : 2 ≤ Fintype.card I) (lt : a < b) :
    (∀ (L : End ℝ (Mat I)) (U : Fin m → Set ℝ),
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ U j ⊆ Ioo a b) →
      ∃ t : Fin m → ℝ, (∀ j, t j ∈ U j) ∧ ∀ (A : ℝ → Mat I) (c : ℝ),
        Solves L A (Icc a b) → (∀ s ∈ Icc a b, State (A s)) →
        (∀ j, Reading (A (t j)) c) →
        ∃! B, Follows L B ∧ EqOn A B (Icc a b) ∧ (∀ s, Reading (B s) c) ∧ Rigid B) ↔
      Fintype.card I ^ 2 < m :=
  T70_extension hd lt State (fun _ v _ => v)

/-- In dimension one every sample time works on a valid window. -/
theorem T70_state_one (hd : Fintype.card I = 1) (lt : a < b)
    {L : End ℝ (Mat I)} {A : ℝ → Mat I} {t c : ℝ}
    (d : Solves L A (Icc a b)) (v : ∀ s ∈ Icc a b, State (A s))
    (r : Reading (A t) c) (ht : t ∈ Icc a b) :
    ∃! B, Follows L B ∧ EqOn A B (Icc a b) ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  haveI : Nonempty I := Fintype.card_pos_iff.mp (by omega)
  apply d.constant ⟨a,left_mem_Icc.mpr lt.le,b,right_mem_Icc.mpr lt.le,lt.ne⟩
  intro s hs
  rw [one_state hd (v s (interior_subset hs)), ← one_state hd (v t ht)]
  exact r

end Unified.Paper
