import Unified.Continuity

/-! One approximate visit, possibly along unrelated histories and
at different times, suffices to approximate white jointly at any two
fixed times under either conservation premise. -/
noncomputable section
namespace Unified.Limits
open Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder Matrix.Norms.Operator

abbrev Pair (I : Type) [Fintype I] := Snapshot I × Snapshot I
variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I] {Γ : Paths I}

def white (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] : Snapshot I :=
  ⟨mixed I,white_state I⟩

def observed (Γ : Paths I) : Set (Snapshot I) :=
  {X | ∃ γ ∈ Γ, ∃ t, γ t = X.1}

def pairs (Γ : Paths I) (s t : ℝ) : Set (Pair I) :=
  {P | ∃ γ ∈ Γ, γ s = P.1.1 ∧ γ t = P.2.1}

def nearWhite (Γ : Paths I) : Prop := white I ∈ closure (observed Γ)

theorem visits_near (v : visits Γ) : nearWhite Γ := subset_closure v

theorem level_at_white (b : Bool) :
    Cuts.level b (white I) = 0 ∧ ∀ X : Snapshot I, Cuts.level b X = 0 → X = white I := by
  cases b
  · refine ⟨?_,fun X h => Subtype.ext (white_entropy X.2 h)⟩
    change entropyRead _ (white_state I) = 0
    rw [entropyRead,spectrum_deficit (white_state I) SymmetryOrder.Kraus.mixed_spectrum,← bits_deficit]
    exact uniform_bits
  · exact ⟨SymmetryOrder.Prediction.MatrixStates.white_zero,
      fun X h => Subtype.ext (white_prediction X.2 h)⟩

theorem pair_equal {b : Bool} (c : Conserved Γ (Cuts.source b)) {s t : ℝ}
    {P : Pair I} (h : P ∈ closure (pairs Γ s t)) :
    Cuts.level b P.1 = Cuts.level b P.2 := by
  have l := level_continuous I b
  have eq : pairs Γ s t ⊆ {p : Pair I | Cuts.level b p.1 = Cuts.level b p.2} := by
    rintro p ⟨γ,m,x,y⟩
    exact conserved_iff_pairs.mp c p.1 p.2 ⟨γ,m,s,t,x,y⟩
  exact closure_minimal eq (isClosed_eq (l.comp continuous_fst) (l.comp continuous_snd)) h

theorem simultaneous (v : admissible Γ) (near : nearWhite Γ) {b : Bool}
    (c : Conserved Γ (Cuts.source b)) (s t : ℝ) :
    (white I,white I) ∈ closure (pairs Γ s t) := by
  letI := compact_snapshots I
  let A := {z : Snapshot I × Pair I | z.2 ∈ closure (pairs Γ s t) ∧
    Cuts.level b z.1 = Cuts.level b z.2.1 ∧ Cuts.level b z.1 = Cuts.level b z.2.2}
  have l := level_continuous I b
  have cl : IsClosed A := (isClosed_closure.preimage continuous_snd).inter
    ((isClosed_eq (l.comp continuous_fst) (l.comp (continuous_fst.comp continuous_snd))).inter
      (isClosed_eq (l.comp continuous_fst) (l.comp (continuous_snd.comp continuous_snd))))
  have sub : observed Γ ⊆ Prod.fst '' A := by
    rintro X ⟨γ,m,u,h⟩
    let Y : Snapshot I := ⟨_,v γ m s⟩
    let Z : Snapshot I := ⟨_,v γ m t⟩
    exact ⟨(X,Y,Z),⟨subset_closure ⟨γ,m,rfl,rfl⟩,
      conserved_iff_pairs.mp c X Y ⟨γ,m,u,s,h,rfl⟩,
      conserved_iff_pairs.mp c X Z ⟨γ,m,u,t,h,rfl⟩⟩,rfl⟩
  obtain ⟨⟨X,Y,Z⟩,⟨p,e,f⟩,eq⟩ := closure_minimal sub
    (cl.isCompact.image continuous_fst).isClosed near
  change X = white I at eq
  have w := level_at_white (I:=I) b
  have hy : Y = white I := w.2 _ (e.symm.trans ((congrArg _ eq).trans w.1))
  have hz : Z = white I := w.2 _ (f.symm.trans ((congrArg _ eq).trans w.1))
  subst Y Z
  exact p

end Unified.Limits
