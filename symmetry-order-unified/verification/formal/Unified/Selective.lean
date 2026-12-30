import Unified.Encode

/-! Leave every listed scalar except one constant. The designated
measurement separates times exactly when their sines differ. -/
noncomputable section
namespace Unified.Settings
open Finset
open scoped ContDiff

variable {T : Finset Label} {k : Label}

theorem extend_list (inside : ∀ l ∈ T, valid l) {n : ℕ} (size : T.card ≤ n) :
    ∃ U : Finset Label, T ⊆ U ∧ U.card = n ∧ ∀ l ∈ U, valid l := by
  induction n, size using Nat.le_induction with
  | base => exact ⟨T,Subset.rfl,rfl,inside⟩
  | succ n _ ih =>
    obtain ⟨U,sub,h,ok⟩ := ih
    obtain ⟨r,hr,e⟩ := (Set.Ioo_infinite (show (0:ℝ)<1 by norm_num)).exists_notMem_finset
      (U.image Prod.snd)
    have out : (true,r) ∉ U := fun v => e (mem_image_of_mem _ v)
    refine ⟨insert (true,r) U,sub.trans (subset_insert _ _),by rw [card_insert_of_notMem out,h],?_⟩
    intro l hl
    rcases mem_insert.mp hl with rfl|w
    · exact ⟨hr.1,hr.2.le⟩
    · exact ok l w

variable (I : Type) [Fintype I] [Nonempty I]

def smoothLaw (p : ℝ → I → ℝ) : Prop :=
  ContDiff ℝ ω p ∧ Function.Periodic p (2*Real.pi) ∧
    (∀ t i, 0 < p t i) ∧ (∀ t, ∑ i, p t i = 1)

theorem selective (size : T.card + 1 ≤ Fintype.card I)
    (inside : ∀ l ∈ T, valid l) (entropy : ∃ l ∈ T, l.1 = false) (hk : k ∈ T) :
    ∃ p : ℝ → I → ℝ, smoothLaw I p ∧
      ∀ l ∈ T, ∀ s t, sample (p s) l = sample (p t) l ↔ l ≠ k ∨ Real.sin s = Real.sin t := by
  obtain ⟨U,sub,card,ok⟩ := extend_list inside (show T.card ≤ Fintype.card I - 1 by omega)
  obtain ⟨l,hl,r⟩ := entropy
  obtain ⟨m,hm⟩ := first_exists (T:=U) ⟨l,sub hl,r⟩
  obtain ⟨S,hS⟩ := make_plan (weight_pos I) ok hm
  have c : Fintype.card I = Fintype.card (Axes ↥(U.erase m)) := by
    unfold Axes
    rw [Fintype.card_option,Fintype.card_option,Fintype.card_coe,
      card_erase_add_one hm.1,card]
    omega
  let e := Fintype.equivOfCardEq c
  obtain ⟨q,ε,hε,cd,per,pos,mass,values⟩ := prescribe S _ (axis_ne U m k)
  let p (t : ℝ) (i : I) := q t (e i)
  have hp (t : ℝ) (i : I) : 0 < p t i := pos t (e i)
  have n (t : ℝ) : ∑ i, p t i = 1 := (e.sum_comp (q t)).trans (mass t)
  have f : ContDiff ℝ ω p := contDiff_pi.mpr fun i => contDiff_pi.mp cd (e i)
  have read (t : ℝ) (j : Label) (u : j ∈ T) :
      ∑ i, term (weight I) j (p t i) = record S (q t) (axis U m j) := by
    unfold record
    simpa only [hS _ (sub u),p] using e.sum_comp (fun i => scalar S (q t i) (axis U m j))
  refine ⟨p,⟨f,fun t => funext fun i => congrFun (per t) (e i),hp,n⟩,?_⟩
  intro j hj s t
  rw [sample_iff (hp s) (hp t) (n s) (n t) (inside j hj),read s j hj,read t j hj,
    values s,values t,add_right_inj]
  by_cases h : j = k
  · simp [h,mul_right_inj' hε.ne']
  · have ne : axis U m j ≠ axis U m k := fun x => h (axis_inj (sub hj) (sub hk) x)
    simp [ne,h]

end Unified.Settings
