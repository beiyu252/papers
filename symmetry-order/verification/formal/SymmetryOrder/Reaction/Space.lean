import SymmetryOrder.Reaction.Bridge
import SymmetryOrder.Intrinsic.Reading

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Reaction

open Rate Intrinsic

/-!
# Arbitrary marked slices

A scanner can return to a site with a different setting, a different
probe, even a different reference for its stress. Geometry is checked
on the actual slice, including the probe that sources it.
-/

variable {X U Y Z V W A : Type*}
  [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
  [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
  [AddCommGroup A] [Module ℝ A]
  {R : Rulers X U} {G k s t : ℝ}

def register (d : Register Y) (G k i : ℝ) (P : Experiment V)
    (S : Y → Sample) (b : Y → ℝ) :=
  d (fun y => ENNReal.ofReal ((send P (S y) k (b y)).read i G k))

theorem covered {ν : Measure Y} {u : Y → X} {d : Register Y}
    (hu : Measurable u) (cov : covers ν u (R.measure t)) (hd : Cells ν d)
    (m : Measurable (R.localValue G k t))
    {P : Experiment V} {i : ℝ} (hi : 0 < i) (hk : 0 ≤ k)
    (S : Y → Sample) (matchup : ∀ y, (S y).B = R.measured t (u y)) (b : Y → ℝ)
    (so : i = P.I) :
    register d G k i P S b = R.total G k t := by
  have a : (fun y => ENNReal.ofReal ((send P (S y) k (b y)).read i G k)) =
      R.localValue G k t ∘ u := by
    funext y
    rw [so,decoder (so ▸ hi) _ _ hk,matchup y]
    rfl
  rw [register,a]
  exact scan hu cov hd m

theorem fixed {J : Set ℝ} (o : IsOpen J) (f : R.fixed J) (hs : s ∈ J) (ht : t ∈ J)
    {P : Experiment A} {Q : Experiment V} {T : Experiment W}
    (z : Sample) (a l c : ℝ) (hi : 0 < P.I) (hk : 0 ≤ k)
    {ν : Measure Y} {u : Y → X} {d : Register Y}
    (hu : Measurable u) (cu : covers ν u (R.measure s)) (hd : Cells ν d)
    (m : Measurable (R.localValue G k s))
    (S : Y → Sample) (g : ∀ y, (S y).B = R.measured s (u y)) (b : Y → ℝ)
    {μ : Measure Z} {v : Z → X} {e : Register Z}
    (hv : Measurable v) (cv : covers μ v (R.measure t)) (he : Cells μ e)
    (n : Measurable (R.localValue G k t))
    (L : Z → Sample) (h : ∀ y, (L y).B = R.measured t (v y)) (r : Z → ℝ)
    (so : total P z a l c = total Q z 0 1 0) (so' : total P z a l c = total T z 0 1 0) :
    let i := total P z a l c
    register d G k i Q S b = R.total G k s ∧
    register e G k i T L r = R.total G k t ∧
    register d G k i Q S b = register e G k i T L r := by
  have j : 0 < total P z a l c := (sum P z a l c).symm ▸ hi
  have x := covered hu cu hd m j hk S g b (so.trans (sum Q _ _ _ _))
  have y := covered hv cv he n j hk L h r (so'.trans (sum T _ _ _ _))
  exact ⟨x,y,x.trans ((R.unchanged G k o f hs ht).trans y.symm)⟩

end SymmetryOrder.Reaction
