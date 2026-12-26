import SymmetryOrder.Rate.Reconstruct
import SymmetryOrder.Rate.Variation
import SymmetryOrder.Gravity.PredictionExamples

noncomputable section

open Set
open scoped ENNReal

namespace SymmetryOrder.Rate

open Radial

/-!
# An end with no asymptotic flatness hypothesis

A monotone profile from a regular centre has extended variation equal
to the earlier gravitational energy. This recovers its binding term
and explicitly allows infinite mass at a noncompact end.
-/

variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D}
    {G z : ℝ}

theorem monotone_end (C : Cluster G) : total C.m (Ici 0) = C.energy := by
  apply le_antisymm
  · apply least.mpr
    intro n u hu hs
    have hn : 0 ≤ u n := hs n
    have hb : bill C.m n u ≤ total C.m (Icc 0 (u n)) :=
      eVariationOn.sum_le_of_monotoneOn_Iic C.m (hu.monotoneOn _)
        (fun i hi => ⟨hs i,hu hi⟩)
    rw [rising hn (C.mono.mono Icc_subset_Ici_self),C.center,sub_zero] at hb
    exact hb.trans (C.mass_le_energy _ hn)
  · apply iSup_le
    intro x
    have hx : 0 ≤ max x 0 := le_max_right _ _
    have h := eVariationOn.mono C.m (Icc_subset_Ici_self (a := (0:ℝ)) (b := max x 0))
    change total C.m (Icc 0 (max x 0)) ≤ _ at h
    rw [rising hx (C.mono.mono Icc_subset_Ici_self),C.center,sub_zero] at h
    exact h

def endRead (G : ℝ) (Q : Experiment B) (z : ℝ) (U : Experiment D) (S : Radial.Slice G) :=
  total (fun x => recover G (Radial.radius x) Q z U 0 (S.q x)) (Ici 0)

theorem end_identity (L : Link P Q U) (hp : 0 < reference Q z) (S : Radial.Slice G) :
    endRead G Q z U S = S.gravitating := by
  have e : (fun x => recover G (Radial.radius x) Q z U 0 (S.q x)) = S.cluster.m := by
    funext x
    rw [recover_eq L hp]
    change _ = Radial.radius x*(1-S.q x^2)/(2*G)
    ring
  rw [endRead,e,monotone_end,S.energy_identity]

theorem binding (L : Link P Q U) (hp : 0 < reference Q z) (S : Radial.Slice G) :
    endRead G Q z U S + S.binding = S.properMatter := by
  rw [end_identity L hp]
  exact S.proper_split

theorem static_end {U' : Experiment D} (L : Link P Q U) (L' : Link P Q U')
    (hp : 0 < reference Q z) (S S' : Radial.Slice G) (hf : ∀ x > 0, S.q x = S'.q x) :
    endRead G Q z U S = endRead G Q z U' S' := by
  rw [end_identity L hp,end_identity L' hp,S.energy_identity,S'.energy_identity,
    ← monotone_end,← monotone_end]
  apply eVariationOn.eq_of_eqOn
  intro x hx
  change Radial.radius x*(1-S.q x^2)/(2*G) = Radial.radius x*(1-S'.q x^2)/(2*G)
  rcases (show 0 ≤ x from hx).eq_or_lt with e|h
  · rw [← e,S.center,S'.center]
  · rw [hf x h]

theorem divergent (L : Link P Q U) (hp : 0 < reference Q z) {a : ℝ}
    (ha : 0 < a) (hg : 0 < G) :
    let K := (LogStar.centralProfile ha hg).clock
    ∀ t, endRead G Q z U (K.sample t).data.spatial = ∞ := by
  intro K t
  rw [end_identity L hp]
  rw [← Data.massEnergy_eq,← Data.energy_eq,← EinsteinInput.energy_eq]
  exact ((infinite_prediction ha hg).2.2.2.2 t).1

end SymmetryOrder.Rate
