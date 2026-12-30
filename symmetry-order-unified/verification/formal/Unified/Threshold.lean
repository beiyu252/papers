import Unified.Comparison
import Unified.AnalyticPaths

/-! Universal dimension threshold and independent failures when either
of the original hypotheses is retained on its own. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder ContDiff Matrix.Norms.Operator

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {Γ : Paths ι} {ρ : ℝ → Mat ι}

def admissible (Γ : Paths ι) : Prop := ∀ γ ∈ Γ, ∀ s, State (γ s)
def visits (Γ : Paths ι) : Prop := ∃ γ ∈ Γ, ∃ s, γ s = mixed ι

def regularPath (ρ : ℝ → Mat ι) : Prop :=
  (∀ s, State (ρ s)) ∧ (∀ s, (ρ s).PosDef) ∧ ContDiff ℝ ω ρ ∧ Function.Periodic ρ (2*Real.pi)

def regularFamily (Γ : Paths ι) : Prop := ∀ γ ∈ Γ, regularPath γ

/-- True tests the implication from prediction to entropy.
False tests the implication from entropy to prediction. -/
def implication (b : Bool) (Γ : Paths ι) : Prop :=
  if b then Conserved Γ predictionRead → Conserved Γ entropyRead
  else Conserved Γ entropyRead → Conserved Γ predictionRead

omit [DecidableEq ι] [Nonempty ι] in
theorem singleton_conserved (F : Reader ι) (v : ∀ s, State (ρ s)) :
    Conserved {ρ} F ↔ ∀ s t, F _ (v s) = F _ (v t) := by
  constructor
  · exact fun h => fun s t => h ρ (Set.mem_singleton _) s t _ _
  · rintro h γ hγ s t a b
    obtain rfl := Set.mem_singleton_iff.mp hγ
    exact h s t

theorem small_family (hd : Fintype.card ι ≤ 2) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) := by
  exact ⟨⟨fun h X Y p => (low_dimension hd X Y).1.mp (conserved_iff_pairs.mp h X Y p),
    fun h => (iso_conserves h).1⟩,
    ⟨fun h X Y p => (low_dimension hd X Y).2.mp (conserved_iff_pairs.mp h X Y p),
    fun h => (iso_conserves h).2⟩⟩

theorem low_implication (hd : Fintype.card ι ≤ 2) (b : Bool) (Γ : Paths ι) :
    implication b Γ := by
  obtain ⟨x,y⟩ := small_family (Γ:=Γ) hd
  cases b
  · exact x.mpr ∘ y.mp
  · exact y.mpr ∘ x.mp

theorem analytic_counter (hd : 3 ≤ Fintype.card ι) (b : Bool) :
    ∃ ρ : ℝ → Mat ι, regularPath ρ ∧ ¬implication b {ρ} := by
  obtain ⟨ε,hε,w⟩ := Chart.analytic_paths hd
  obtain ⟨γ,v,pos,sm,per,e⟩ := w b
  refine ⟨γ,⟨v,pos,sm,per⟩,?_⟩
  have hdiff (x : ℝ) : Chart.factor ι * x ≠ Chart.factor ι * (x + ε) := by
    exact (mul_lt_mul_of_pos_left (lt_add_of_pos_right x hε) (Chart.factor_pos _)).ne
  unfold implication
  rw [singleton_conserved _ v,singleton_conserved _ v]
  cases b
  · simp only [Bool.false_eq_true, if_false, _root_.not_imp]
    refine ⟨fun s t => (e s).1.trans (e t).1.symm,fun h => ?_⟩
    have a := ((e 0).2.symm.trans (h _ _)).trans (e (Real.pi/2)).2
    simp only [Chart.traceCurve, Bool.false_eq_true, if_false, Real.sin_zero, mul_zero,
      add_zero,Real.sin_pi_div_two,mul_one] at a
    exact hdiff _ a
  · simp only [if_true, _root_.not_imp]
    refine ⟨fun s t => (e s).2.trans (e t).2.symm,fun h => ?_⟩
    have a := ((e 0).1.symm.trans (h _ _)).trans (e (Real.pi/2)).1
    simp only [Chart.traceCurve, if_true,Real.sin_zero,mul_zero,
      add_zero,Real.sin_pi_div_two,mul_one] at a
    exact hdiff _ a

theorem full_hypotheses (valid : admissible Γ) (cv : Convex ℝ Γ)
    (visit : visits Γ) (b : Bool) : implication b Γ := by
  obtain ⟨x,y⟩ := convex_family_equivalence (Γ:=Γ) valid cv visit
  cases b
  · exact x.mpr ∘ y.mp
  · exact y.mpr ∘ x.mp

omit [DecidableEq ι] [Nonempty ι] in
theorem insert_constant (F : Reader ι) (A : Mat ι) :
    Conserved (insert (fun _ => A) Γ) F ↔ Conserved Γ F := by
  constructor
  · exact fun h γ m => h γ (Set.mem_insert_of_mem _ m)
  · intro h γ m
    rcases Set.mem_insert_iff.mp m with e|m
    · subst γ
      exact fun _ _ _ _ => rfl
    · exact h γ m

theorem white_regular (ι : Type) [Fintype ι] [Nonempty ι] [DecidableEq ι] :
    regularPath (fun _ => mixed ι) := by
  refine ⟨fun _ => white_state ι,fun _ => ?_,contDiff_const,fun _ => rfl⟩
  have m : mixed ι = SymmetryOrder.Kraus.diag (fun _ : ι => weight ι) := by
    ext i j
    by_cases h : i = j <;> simp [h, mixed, SymmetryOrder.Kraus.diag,weight]
  rw [m]
  apply Matrix.PosDef.diagonal
  intro i
  simpa using weight_pos ι

/-- For each direction there are counterexamples even among analytic,
periodic, everywhere positive definite paths. The two families differ
only in the addition of a stationary maximally mixed path. -/
theorem separate_failures (hd : 3 ≤ Fintype.card ι) (b : Bool) :
    ∃ ρ : ℝ → Mat ι,
      let Γ₁ : Paths ι := {ρ}
      let Γ₂ : Paths ι := insert (fun _ => mixed ι) Γ₁
      (regularFamily Γ₁ ∧ Convex ℝ Γ₁ ∧ ¬visits Γ₁ ∧ ¬implication b Γ₁) ∧
      (regularFamily Γ₂ ∧ visits Γ₂ ∧ ¬Convex ℝ Γ₂ ∧ ¬implication b Γ₂) := by
  obtain ⟨γ,h,no⟩ := analytic_counter hd b
  have cv : Convex ℝ ({γ} : Paths ι) := convex_singleton _
  have one : regularFamily ({γ} : Paths ι) := by
    intro η e
    exact (Set.mem_singleton_iff.mp e).symm ▸ h
  let Γ₂ : Paths ι := insert (fun _ => mixed ι) {γ}
  have two : regularFamily Γ₂ := by
    intro η e
    rcases Set.mem_insert_iff.mp e with rfl|e
    · exact white_regular ι
    · exact one η e
  have vt : visits Γ₂ := ⟨_,Set.mem_insert _ _,0,rfl⟩
  have no' : ¬implication b Γ₂ := by
    unfold Γ₂ implication
    rw [insert_constant,insert_constant]
    exact no
  have ok {Λ : Paths ι} (hh : regularFamily Λ) : admissible Λ := fun η e => (hh η e).1
  exact ⟨γ,⟨one,cv,fun v => no (full_hypotheses (ok one) cv v b),no⟩,
    two,vt,fun c => no' (full_hypotheses (ok two) c vt b),no'⟩

theorem dimension_iff (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι] (b : Bool) :
    (∀ Γ : Paths ι, implication b Γ) ↔ Fintype.card ι ≤ 2 := by
  refine ⟨fun h => ?_,fun hd => low_implication hd b⟩
  by_contra! neg
  obtain ⟨γ,_,no⟩ := analytic_counter (ι:=ι) neg b
  exact no (h {γ})

end Unified
