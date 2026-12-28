import SymmetryOrder.Intrinsic.Tidal
import SymmetryOrder.Intrinsic.StarField

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Star.Twins

open Spherical Tidal Directional.Axes
open Body

/-!
# Two complete star models with identical point data

Each probe is at twice the surface radius, strictly in the vacuum.
At G = 1 the masses differ by a factor of eight. The entire
intrinsic tensor and the full strain agree at the two events.
-/

def small : Body := ⟨1/8,1,by norm_num,by norm_num,by norm_num⟩
def large : Body := ⟨1/8,2,by norm_num,by norm_num,by norm_num⟩

theorem data (B : Body) {r : ℝ} (h : B.R ≤ r) (c : ℝ) :
    let j := B.outsideJet r c
    j.spatial = diagonal (2*B.tide r) (-B.tide r) (-B.tide r) ∧
      j.speeds = diagonal 0 0 0 := by
  obtain ⟨q,b,_⟩ := B.outside_curvature h c
  dsimp only
  rw [← q,← b]
  simp [Jet.spatial,Jet.round,Jet.cross,Jet.speeds,outsideJet]

theorem identical (c d : ℝ) :
    (small.outsideJet 2 c).spatial = (large.outsideJet 4 d).spatial ∧
    (small.outsideJet 2 c).speeds = (large.outsideJet 4 d).speeds := by
  obtain ⟨f,g⟩ := data small (by norm_num [small] : small.R ≤ 2) c
  obtain ⟨p,q⟩ := data large (by norm_num [large] : large.R ≤ 4) d
  have e : small.tide 2 = large.tide 4 := by norm_num [tide,m,small,large]
  rw [f,g,p,q,e]
  exact ⟨rfl,rfl⟩

theorem impossible :
    ¬ ∃ f : Six ℝ → Six ℝ → ℝ, ∀ B : Body, ∀ r > B.R, ∀ c,
      f (B.outsideJet r c).spatial (B.outsideJet r c).speeds = B.mass 1 := by
  rintro ⟨f,w⟩
  have e := w small 2 (by norm_num [small]) 0
  rw [(identical 0 0).1,(identical 0 0).2,w large 4 (by norm_num [large])] at e
  norm_num [mass,m,small,large] at e

theorem measured (B : Body) {r : ℝ} (h : B.R ≤ r) (c G : ℝ) :
    let j := B.outsideJet r c
    weigh G j.round j.dT j.dX = B.mass G := by
  have e := (B.outside h).1
  dsimp only
  rw [exact_mass (vacuum _ (B.exterior h c).1) e (by rfl)]
  change Jet.mass G r (r*0) (r*(B.outer r/r)) = _
  rw [mul_zero,mul_div_cancel₀ _ e.ne',B.sphere_mass h]

theorem resolve (c d : ℝ) :
    let j := small.outsideJet 2 c
    let k := large.outsideJet 4 d
    j.round = k.round ∧ weigh 1 j.round j.dT j.dX = 1/16 ∧
      weigh 1 k.round k.dT k.dX = 1/2 := by
  have h : small.R ≤ 2 := by norm_num [small]
  have a : large.R ≤ 4 := by norm_num [large]
  dsimp only
  rw [measured small h,measured large a,(small.outside_curvature h c).1,
    (large.outside_curvature a d).1]
  norm_num [mass,tide,m,small,large]

end SymmetryOrder.Intrinsic.Star.Twins
