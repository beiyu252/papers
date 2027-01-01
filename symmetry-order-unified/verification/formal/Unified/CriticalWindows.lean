import Unified.SamplingClock

/-!
The projection to fewer sampling times retains an open box of failures. The lower bound holds for positive definite local solutions and for the almost-everywhere test.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
variable {J R : Type} [Fintype J] [Fintype R] {a b : ℝ} {L : End ℝ (Mat I)}
    {t : J → ℝ}

omit [Nonempty I] in
theorem failure_box (inside : ∀ j, t j ∈ Ioo a b)
    (h : ∀ᶠ u in 𝓝 t, Failure L (Icc a b) u) (le : Fintype.card R ≤ Fintype.card J) :
    ∃ U : R → Set ℝ, (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ U i ⊆ Ioo a b) ∧
      ∀ u : R → ℝ, (∀ i, u i ∈ U i) → Failure L (Icc a b) u := by
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le le
  obtain ⟨δ,p,d⟩ := Metric.mem_nhds_iff.mp h
  refine ⟨fun i => Metric.ball (t (e i)) δ ∩ Ioo a b,
    fun i => ⟨Metric.isOpen_ball.inter isOpen_Ioo,⟨_,Metric.mem_ball_self p,inside (e i)⟩,
      inter_subset_right⟩,?_⟩
  intro u hu
  let v := Function.extend e u t
  have incl : v ∈ Metric.ball t δ := by
    apply (dist_pi_lt_iff p).mpr
    intro j
    by_cases k : ∃ i, e i = j
    · obtain ⟨i,rfl⟩ := k
      rw [show v (e i) = u i from e.injective.extend_apply _ _ _]
      exact (hu i).1
    · rw [show v j = t j from Function.extend_apply' _ _ _ k,dist_self]
      exact p
  obtain ⟨A,c,ode,n,z,w⟩ := d incl
  refine ⟨A,c,ode,n,z,fun i => ?_⟩
  rw [← show v (e i) = u i from e.injective.extend_apply _ _ _]
  exact w _

theorem critical_windows (hd : 2 ≤ Fintype.card I) (lt : a < b) :
    ∃ L : End ℝ (Mat I), ∀ m : ℕ, m ≤ Fintype.card I ^ 2 →
      ∃ U : Fin m → Set ℝ,
        (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ U i ⊆ Ioo a b) ∧
        ∀ t : Fin m → ℝ, (∀ i, t i ∈ U i) → Failure L (Icc a b) t := by
  have p : 2^2 ≤ Fintype.card I ^ 2 := Nat.pow_le_pow_left hd 2
  let n := Fintype.card I ^ 2 - 3
  have dim : Fintype.card I ^ 2 = n+3 := by unfold n; omega
  obtain ⟨L,hl⟩ := bad_open hd dim
  obtain ⟨M,t,mem,u⟩ := fit_window lt hl
  refine ⟨M,fun m small => failure_box mem u ?_⟩
  simp [Events]
  omega

theorem sharp (hd : 2 ≤ Fintype.card I) (m : ℕ) :
    Adequate I m ↔ Fintype.card I ^ 2 < m := by
  constructor
  · intro h
    by_contra! small
    obtain ⟨L,w⟩ := critical_windows hd (show (0:ℝ) < 1 by norm_num)
    obtain ⟨U,o,r⟩ := w m small
    obtain ⟨t,a,b⟩ := h.2 L U (fun i => (o i).1) (fun i => (o i).2.1)
    obtain ⟨A,c,d,n,_,e⟩ := r t a
    exact b ⟨A,c,d,n,e⟩
  · intro size
    refine ⟨(Nat.zero_le _).trans_lt size,fun M _ op ne => ?_⟩
    exact prescribed (fixed_generic M (J := Fin m) (by simpa using size)).2 op ne

end

section
open MeasureTheory
open scoped ComplexOrder
open Window

variable {J : Type} {a b : ℝ} {L : End ℝ (Mat I)} {t : J → ℝ} {m : ℕ}

omit [Nonempty I] in
theorem Failure.bad (h : Failure L (Icc a b) t) : t ∈ BadFor L J := by
  obtain ⟨A,c,d,n,_,e⟩ := h
  exact ⟨A,c,d,n,e⟩

theorem Failure.window (h : Failure L (Icc a b) t) (lt : a < b) :
    ∃ (A : ℝ → Mat I) (c : ℝ), Solves L A (Icc a b) ∧
      (∀ s ∈ Icc a b, State (A s) ∧ (A s).PosDef) ∧ (∀ j, Reading (A (t j)) c) ∧
      ∀ r, (Icc a b ∩ Fiber A r).Finite ∧ ∃ s ∈ Ioo a b, ¬ Reading (A s) r := by
  obtain ⟨A,c,d,n,z,e⟩ := h
  refine ⟨A,c,Solves.of_global d ordConnected_Icc,z,e,fun r => ?_⟩
  have f := Contact.finite_hits d n r (K:=Icc a b) isCompact_Icc
  refine ⟨f,?_⟩
  by_contra! all
  exact Ioo_infinite lt (f.subset (fun s hs => ⟨Ioo_subset_Icc_self hs,all s hs⟩))

def WindowAdequate (I : Type) [Fintype I] [DecidableEq I] (a b : ℝ) (m : ℕ) : Prop :=
  ∀ (L : End ℝ (Mat I)) (U : Fin m → Set ℝ),
    (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ U j ⊆ Ioo a b) →
    ∃ t : Fin m → ℝ, (∀ j, t j ∈ U j) ∧ ∀ (A : ℝ → Mat I) (c : ℝ),
      Solves L A (Icc a b) → (∀ s ∈ Icc a b, State (A s) ∧ (A s).PosDef) →
      (∀ j, Reading (A (t j)) c) → ∀ s ∈ Icc a b, Reading (A s) c

theorem sharp_window (hd : 2 ≤ Fintype.card I) (lt : a < b) :
    WindowAdequate I a b m ↔ Fintype.card I ^ 2 < m := by
  constructor
  · intro h
    by_contra! few
    obtain ⟨M,w⟩ := critical_windows hd lt
    obtain ⟨U,q,f⟩ := w m few
    obtain ⟨u,i,k⟩ := h M U q
    obtain ⟨A,c,d,z,e,no⟩ := (f u i).window lt
    obtain ⟨s,hs,r⟩ := (no c).2
    exact r (k A c d z e s (Ioo_subset_Icc_self hs))
  · intro size M U op
    obtain ⟨u,i,k⟩ := ((sharp hd m).mpr size).2 M U (fun j => (op j).1)
      (fun j => (op j).2.1)
    haveI : Nonempty (Fin m) := ⟨⟨0,(Nat.zero_le _).trans_lt size⟩⟩
    refine ⟨u,i,fun A c d _ e => ?_⟩
    obtain ⟨B,⟨_,eq,all,_⟩,_⟩ := fixed_window k d
      (fun j => Ioo_subset_Icc_self ((op j).2.2 (i j))) e
    exact fun s hs => by rw [eq hs]; exact all s

theorem sharp_volume (hd : 2 ≤ Fintype.card I) :
    (∀ L : End ℝ (Mat I), volume (BadFor L (Fin m)) = 0) ↔ Fintype.card I ^ 2 < m := by
  constructor
  · intro h
    by_contra! few
    obtain ⟨M,w⟩ := critical_windows hd (show (0:ℝ)<1 by norm_num)
    obtain ⟨U,q,f⟩ := w m few
    let O := {t : Fin m → ℝ | ∀ i, t i ∈ U i}
    have o : IsOpen O := by
      rw [show O = ⋂ j, (fun t : Fin m → ℝ => t j) ⁻¹' U j by ext; simp [O]]
      exact isOpen_iInter_of_finite fun j => (q j).1.preimage (continuous_apply _)
    choose t ht using fun i => (q i).2.1
    have sub : O ⊆ BadFor M (Fin m) := fun u hu => (f u hu).bad
    exact (o.measure_pos volume ⟨t,ht⟩).ne' (measure_mono_null sub (h M))
  · exact fun size M => (fixed_generic M (J := Fin m) (by simpa using size)).1

end

end Unified.SharpSamples
