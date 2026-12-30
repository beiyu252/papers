import Unified.Dip
import Unified.HybridLaw
import Unified.Both

/-! The two-spectrum bound in dimension three is attained by a jump.
Continuity excludes the jump. In larger dimensions even analyticity
does not suffice for simultaneous conservation to imply isospectrality. -/
noncomputable section
namespace Unified.Doublet
open Finset Matrix SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

def point {x : ℝ} (h : x ∈ Set.Icc (0:ℝ) (1/9)) : Snapshot (Fin 3) :=
  ⟨_,Examples.diagonal_state (valid h)⟩

theorem distinct {x y : ℝ} (h : x ∈ Set.Icc (0:ℝ) (1/9))
    (k : y ∈ Set.Icc (0:ℝ) (1/9)) (lt : x < y) : ¬sameSpectrum (point h) (point k) := by
  intro iso
  let f (z : ℝ) := max (y-z) 0
  have fx := spectral_sum (X:=point h) (SymmetryOrder.Kraus.spectrum_diagonal (valid h)) f
  have fy := spectral_sum (X:=point k) (SymmetryOrder.Kraus.spectrum_diagonal (valid k)) f
  have eq := all_statistics (powers_of_multiplicity (levelsOf (point h)) (levelsOf (point k)) iso) f
  rw [fx,fy] at eq
  have z (i : Fin 3) (_ : i ∈ univ) : f (law y i) = 0 :=
    max_eq_right (sub_nonpos.mpr (least k i))
  rw [sum_eq_zero z] at eq
  have pos : 0 < ∑ i, f (law x i) :=
    sum_pos' (fun _ _ => le_max_right _ _) ⟨0,mem_univ _,lt_max_of_lt_left (sub_pos.mpr lt)⟩
  exact pos.ne' eq

theorem point_positive {x : ℝ} (h : x ∈ Set.Icc (0:ℝ) (1/9)) (hx : 0 < x) :
    (point h).1.PosDef := by
  apply Matrix.PosDef.diagonal
  intro i
  simpa using hx.trans_le (least h i)

theorem three_jump :
    ∃ X Y : Snapshot (Fin 3), X.1.PosDef ∧ Y.1.PosDef ∧ ¬sameSpectrum X Y ∧
      Conserved {Cuts.jump X Y} predictionRead ∧ Conserved {Cuts.jump X Y} entropyRead ∧
      ¬familyIso {Cuts.jump X Y} := by
  obtain ⟨x,y,hx,hy,eq⟩ := two_hits
  have h : x ∈ Set.Icc (0:ℝ) (1/9) := ⟨hx.1.le,(hx.2.trans middle.2).le⟩
  have k : y ∈ Set.Icc (0:ℝ) (1/9) := ⟨(middle.1.trans hy.1).le,hy.2.le⟩
  have no := distinct h k (hx.2.trans hy.1)
  obtain ⟨a,b⟩ := Examples.diagonal_readouts (valid h)
  obtain ⟨c,d⟩ := Examples.diagonal_readouts (valid k)
  refine ⟨point h,point k,point_positive _ hx.1,point_positive _ (middle.1.trans hy.1),no,
    (Cuts.jump_read _ _ true).mpr ?_,(Cuts.jump_read _ _ false).mpr ?_,fun iso => ?_⟩
  · exact a.trans ((constant_gain h).trans ((constant_gain k).symm.trans c.symm))
  · exact b.trans (eq.trans d.symm)
  · exact no (iso _ _ ⟨_,Set.mem_singleton _,0,1,by simp [Cuts.jump],by simp [Cuts.jump]⟩)

theorem joint_threshold (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] :
    (∀ ρ : ℝ → Mat I, (∀ s, State (ρ s)) → Continuous ρ →
      Conserved {ρ} predictionRead → Conserved {ρ} entropyRead → familyIso {ρ}) ↔
      Fintype.card I ≤ 3 := by
  constructor
  · intro all
    by_contra! no
    obtain ⟨ρ,h,_,g,e,_,bad,_⟩ := Settings.both_without_iso (I:=I) no
    exact bad (all ρ h.1 h.2.2.1.continuous g e)
  · intro hd ρ h c g e
    rcases hd.lt_or_eq with lt|eq
    · exact (small_family (Γ:={ρ}) (by omega)).1.mp g
    · exact (Hybrid.three_continuous eq h c).mp ⟨g,e⟩

end Unified.Doublet
