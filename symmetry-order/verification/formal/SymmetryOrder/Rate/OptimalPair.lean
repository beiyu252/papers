import SymmetryOrder.Rate.CrossSections

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Both exact optima, including the physical length scale
-/

open Lens

variable {Y X : Type*} [MeasurableSpace X]

namespace Family

variable {S : Family Y X} (d : S.Axes) (w : Rates)

theorem Axes.north_mass (C : ℝ) :
    EqOn (S.profile w C (-1) d.north) (fun x => w.latitude.mass C (sin x)) (Icc 0 π) := by
  intro s hs
  obtain ⟨h,l⟩ := d.latitude s hs
  have m : weighted w (S.leaf d.north s) (-1) =
      w.latitude.coeff (sin s ^ 2)*(S.leaf d.north s).area := by
    rw [weighted,Leaf.area,← Leaf.zeroth]
    apply integral_congr_ae
    filter_upwards [l] with t ht
    dsimp only at ht
    exact w.latitude_value _ (by rw [ht.1,cos_sq']) ht.2.1 ht.2.2
  dsimp only [profile,mass,Curve.mass]
  rw [m,h,sqrt_sq (sin_nonneg_of_mem_Icc hs)]
  ring

theorem Axes.east_mass (C : ℝ) :
    EqOn (S.profile w C 1 d.east) (fun x => w.meridian.mass C (sin x)) (Icc 0 π) := by
  intro s hs
  obtain ⟨h,⟨l⟩⟩ := d.rotated s hs
  have m : weighted w (S.leaf d.east s) 1 =
      w.meridian.coeff (sin s ^ 2)*(S.leaf d.east s).area := l.average w
  dsimp only [profile,mass,Curve.mass]
  rw [m,h,sqrt_sq (sin_nonneg_of_mem_Icc hs)]
  ring

theorem Axes.costs {C : ℝ} (hC : 0 < C) :
    total (S.profile w C 1 d.east) (Icc 0 π) = ENNReal.ofReal (2*(C*w.target)) ∧
    total (S.profile w C (-1) d.north) (Icc 0 π) = ENNReal.ofReal (2*(C*w.reverse)) := by
  have a := (eVariationOn.eq_of_eqOn (d.east_mass w C)).trans (w.meridian.variation hC)
  have b := (eVariationOn.eq_of_eqOn (d.north_mass w C)).trans (w.latitude.variation hC)
  simp only [Curve.mass,one_pow,mul_one,w.peaks.1,w.peaks.2] at a b
  exact ⟨a,b⟩

include d

theorem exact_pair {C : ℝ} (hC : 0 < C) (c : S.smooth w) :
    S.E w C 1 = ENNReal.ofReal (2*(C*w.target)) ∧
    S.E w C (-1) = ENNReal.ofReal (2*(C*w.reverse)) := by
  obtain ⟨a,b⟩ := S.lower w hC c
  obtain ⟨f,g⟩ := d.costs w hC
  exact ⟨le_antisymm ((iInf_le _ d.east).trans_eq f) a,
    le_antisymm ((iInf_le _ d.north).trans_eq g) b⟩

theorem two_speed {ρ G : ℝ} (hr : 0 < ρ) (hg : 0 < G) (c : S.smooth w) :
    S.E w (ρ/(2*G)) 1 = ENNReal.ofReal (ρ/G*(1+w.v^2-2/3*w.v*w.s-16/15*w.s^2)) ∧
    S.E w (ρ/(2*G)) (-1) = ENNReal.ofReal (ρ/G*(1+(w.v-w.s)^2)) := by
  obtain ⟨a,b⟩ := exact_pair d w (by positivity : 0 < ρ/(2*G)) c
  rw [a,b,w.exact_form.1,Rates.reverse]
  constructor <;> congr 1 <;> ring

end Family

end SymmetryOrder.Rate.Shape.Sharp
