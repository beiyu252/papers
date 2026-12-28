import SymmetryOrder.Reaction.LatentSector

noncomputable section

open Set Filter Topology
open scoped ContDiff

namespace SymmetryOrder.Reaction.Spectrum.Radius

/-!
# Agreement of all past derivatives in the regular example

The general statement applies to any scalar readout that is a
smooth function of time along both laboratory histories.
-/

variable {J : Set ℝ}

theorem sameDeriv {f g : ℝ → ℝ} (o : IsOpen J) (p : ContDiffOn ℝ ∞ f J)
    (q : ContDiffOn ℝ ∞ g J) (e : EqOn f g (Iic 0 ∩ J)) (n : ℕ) :
    EqOn (iteratedDeriv n f) (iteratedDeriv n g) (Iic 0 ∩ J) := by
  have reg {u : ℝ → ℝ} (h : ContDiffOn ℝ ∞ u J) (k : ℕ) :
      ContDiffOn ℝ ∞ (iteratedDeriv k u) J := by
    induction k with
    | zero => simpa
    | succ k ih =>
      rw [iteratedDeriv_succ]
      exact ((contDiffOn_infty_iff_deriv_of_isOpen o).mp ih).2
  induction n with
  | zero => simpa
  | succ n ih =>
    intro t ht
    have p' := ((contDiffOn_infty_iff_deriv_of_isOpen o).mp
      (reg p n)).1.differentiableAt (o.mem_nhds ht.2)
    have q' := ((contDiffOn_infty_iff_deriv_of_isOpen o).mp
      (reg q n)).1.differentiableAt (o.mem_nhds ht.2)
    have a : iteratedDeriv n f =ᶠ[𝓝[≤] t] iteratedDeriv n g := by
      filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (o.mem_nhds ht.2)]
        with u hu h
      exact ih ⟨le_trans (mem_Iic.mp hu) (mem_Iic.mp ht.1), h⟩
    rw [iteratedDeriv_succ,iteratedDeriv_succ,
      ← p'.derivWithin (uniqueDiffWithinAt_Iic t),← q'.derivWithin (uniqueDiffWithinAt_Iic t)]
    exact a.derivWithin_eq (ih ht)

variable (P : Radius true J)

theorem smooth_test (test : Frame → ℝ)
    (p : ContDiffOn ℝ ∞ (test ∘ frame P) J)
    (q : ContDiffOn ℝ ∞ (test ∘ frame P.companion) J) (n : ℕ) :
    EqOn (iteratedDeriv n (test ∘ frame P)) (iteratedDeriv n (test ∘ frame P.companion))
      (Iic 0 ∩ J) :=
  sameDeriv P.op p q (fun _ ht => congrArg test (P.agreement ht.2 ht.1)) n

theorem equal_jets (n : ℕ) :
    EqOn (iteratedDeriv n P.a) (iteratedDeriv n P.companion.a) (Iic 0 ∩ J) ∧
    EqOn (iteratedDeriv n P.angle) (iteratedDeriv n P.companion.angle) (Iic 0 ∩ J) :=
  ⟨sameDeriv P.op P.smooth P.companion.smooth
    (fun _ ht => (P.common ht.2 ht.1).1) n,
   sameDeriv P.op P.smooth_angle P.companion.smooth_angle
    (fun _ ht => P.angles ht.2 ht.1) n⟩

end SymmetryOrder.Reaction.Spectrum.Radius
