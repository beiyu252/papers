import Unified.CriticalWindows

/-!
The full-orbit sampling criterion also covers dimension one. If validity is known on a whole interval in dimension one, a single sample identifies the only possible level.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
open MeasureTheory Window
open scoped ComplexOrder
variable {m : ℕ} {a b : ℝ}

theorem scalar_failure (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (few : m ≤ 1) :
    BadFor (LinearMap.id : End ℝ (Mat I)) (Fin m) = univ := by
  apply eq_univ_of_forall
  intro t
  haveI : Subsingleton (Fin m) := Fintype.card_le_one_iff_subsingleton.mp (by simpa)
  have a : ∃ s, ∀ j, t j = s := by
    cases isEmpty_or_nonempty (Fin m) with
    | inl e => exact ⟨0,fun j => (e.false j).elim⟩
    | inr e =>
      obtain ⟨i⟩ := e
      exact ⟨t i,fun j => congrArg t (Subsingleton.elim j i)⟩
  obtain ⟨s,h⟩ := a
  let A (r : ℝ) := Real.exp (r-s) • mixed I
  refine ⟨A,entropyRead _ (white_state I),?_,?_,?_⟩
  · intro r
    simpa [A] using (((hasDerivAt_id' r).sub_const s).exp.smul_const (mixed I))
  · intro hr
    have x := (hr.choose (1+s)).2
    have z := (white_state I).2
    have e : Real.exp 1 = 1 := by
      simpa only [A,add_sub_cancel_right,trace_smul,Complex.real_smul,Complex.mul_re,
        Complex.ofReal_re,Complex.ofReal_im,z,mul_one,zero_mul,sub_zero] using x
    exact one_ne_zero (Real.exp_injective (e.trans Real.exp_zero.symm))
  · intro j
    rw [h j,show A s = mixed I by simp [A]]
    exact ⟨_,rfl⟩

theorem sharp_all (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (m : ℕ) :
    Adequate I m ↔ Fintype.card I ^ 2 < m := by
  by_cases hd : 2 ≤ Fintype.card I
  · exact sharp hd _
  have e := Fintype.card_pos (α := I)
  have p : Fintype.card I ^ 2 = 1 := by rw [show Fintype.card I = 1 by omega]; decide
  constructor
  · intro a
    by_contra! small
    obtain ⟨t,_,no⟩ := a.2 LinearMap.id (fun _ => univ) (fun _ => isOpen_univ)
      (fun _ => univ_nonempty)
    exact no (by rw [scalar_failure I (m:=m) (by omega)]; trivial)
  · intro r
    exact ⟨(Nat.zero_le _).trans_lt r,fun L _ =>
      prescribed (fixed_generic L (J:=Fin m) (by simpa using r)).2⟩

theorem volume_all (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (m : ℕ) :
    (∀ L : End ℝ (Mat I), volume (BadFor L (Fin m)) = 0) ↔ Fintype.card I ^ 2 < m := by
  by_cases hd : 2 ≤ Fintype.card I
  · exact sharp_volume hd
  have e := Fintype.card_pos (α := I)
  have p : Fintype.card I ^ 2 = 1 := by rw [show Fintype.card I = 1 by omega]; decide
  constructor
  · intro h
    by_contra! small
    have r := h LinearMap.id
    rw [scalar_failure I (by omega)] at r
    exact (isOpen_univ.measure_pos volume (univ_nonempty (α:=Fin m → ℝ))).ne' r
  · exact fun size M => (fixed_generic M (J := Fin m) (by simpa using size)).1

omit [Nonempty I] in
theorem one_state (hd : Fintype.card I = 1) {A : Mat I} (v : State A) : A = mixed I := by
  obtain ⟨i,h⟩ := Fintype.card_eq_one_iff.mp hd
  letI : Unique I := ⟨⟨i⟩,h⟩
  apply uniform_state v
  funext j
  have a := (spectral_witness v).1.2
  rw [Fintype.sum_unique] at a
  rw [Subsingleton.elim j default,a]
  simp [weight]

omit [Nonempty I] in
theorem one_window (hd : Fintype.card I = 1) (hm : 0 < m) :
    WindowAdequate I a b m := by
  intro L U o
  choose t ht using fun j => (o j).2.1
  refine ⟨t,ht,fun A c _ v e s hs => ?_⟩
  let j : Fin m := ⟨0,hm⟩
  have r := e j
  rw [one_state hd r.choose] at r
  rwa [one_state hd (v s hs).1]

end

end Unified.SharpSamples
