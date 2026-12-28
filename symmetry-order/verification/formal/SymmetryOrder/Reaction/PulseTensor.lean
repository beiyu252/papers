import SymmetryOrder.Reaction.Pulse

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Pulse

open Intrinsic.Spherical

/-!
# Einstein equations for the pressure pulse
-/

def patch (a t x j : ℝ) : Jet :=
  ⟨⟨acc a t x,0,0,bend a x,j⟩,1/radius a x^2,
    deriv (fun s => acc a s x) t/lapse t x,0,0,0,
    -amp t*cos x/(a^2*lapse t x)-(acc a t x)^2,0,0,-1/radius a x^2⟩

def invariant (a t x : ℝ) := 12/a^2-6/(a^2*lapse t x)

variable {a x : ℝ} (p : 0 < a) (q : x ∈ Ioo 0 π)

include p q

theorem curvature (t j : ℝ) :
    let y := patch a t x j
    y.round = 1/a^2 ∧ y.cross = 1/a^2 ∧
    y.timeSphere = amp t*cos x/(a^2*lapse t x) ∧ y.radial = y.timeSphere ∧
    y.transport = 0 ∧ y.momentum = 0 := by
  have s := sin_pos_of_mem_Ioo q
  have n := positive t x
  have e : 1/radius a x^2-bend a x^2 = 1/a^2 := by
    unfold bend radius
    field_simp
    linear_combination -(sin_sq_add_cos_sq x)
  have f : -acc a t x*bend a x = amp t*cos x/(a^2*lapse t x) := by
    unfold acc bend radius
    field_simp
  simp only [Jet.round,Jet.cross,Jet.timeSphere,Jet.radial,Jet.transport,Jet.momentum,patch,neg_div,neg_mul]
  exact ⟨by linarith,by linarith,by linarith,by linarith,by ring,by ring⟩

theorem equations (t j : ℝ) :
    let y := patch a t x j
    y.einstein = Jet.block (3/a^2) 0 0 (load a t x) (load a t x) ∧
    y.scalar = invariant a t x ∧
    y.h = 0 ∧ y.u = 0 ∧
    Intrinsic.trace3 (Intrinsic.gauss y.spatial y.speeds) = 3/a^2 ∧
    Intrinsic.spread (Intrinsic.gauss y.spatial y.speeds) = 0 := by
  obtain ⟨u,v,w,y,f,g⟩ := curvature p q t j
  dsimp only
  have n := positive t x
  have i : amp t*cos x = lapse t x-1 := by unfold lapse; ring
  rw [((patch a t x j).signals).1,((patch a t x j).signals).2,Jet.scalar_eq,Jet.tensor,u,v,y,w,i,f,g]
  change _ ∧ _ ∧ 0 = (0 : ℝ) ∧ 0 = (0 : ℝ) ∧ _ ∧ _
  exact ⟨by
    unfold load
    congr 1 <;> field_simp <;> ring,
    by unfold invariant; field_simp; ring,
    rfl,rfl,by rw [Jet.block]; ring,by ring⟩

theorem pressure_source (D : Material.Medium) (d : D.density = 3/a^2) (t j : ℝ)
    (h : D.u ≠ 0) :
    let L := fun s => D.live (clock s x)
    let m := D.device.mean (L t)
    let P := load a t x
    (patch a t x j).einstein = Jet.block m 0 0 P P ∧
    |P| ≤ m ∧ (m+P)*lapse t x = 2/a^2 ∧
    deriv L t = turn (0,0,D.μ*lapse t x) (L t) ∧
    deriv L t ≠ 0 ∧ 0 < D.device.dispersion (L t) := by
  dsimp only
  rw [(D.work _ 0).2.1,d]
  exact ⟨(equations p q t j).1,(balance p t x).2.1,(balance p t x).1,
    (D.evolution (ticking t x)).deriv,D.active (ticking t x) (positive t x) h⟩

end SymmetryOrder.Reaction.Pulse
