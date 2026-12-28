import SymmetryOrder.Intrinsic.StarJet

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Star.Body

open Spherical
open Directional.Berger.Index

/-!
# Gravitational binding in an exact static solution

The pressure below is 8πG times the physical pressure. The interior
is isotropic and satisfies the dominant energy inequality. Outside
the surface the Ricci tensor vanishes but the area channel survives.
-/

variable (B : Body)

def pressure (r : ℝ) := 3*B.c*(B.inner r-B.s)/(3*B.s-B.inner r)
def tide (r : ℝ) := B.m/r^3

theorem dominant {r : ℝ} (h : r ∈ Icc 0 B.R) :
    0 ≤ B.pressure r ∧ B.pressure r ≤ 3*B.c := by
  obtain ⟨p,d,q,_,w⟩ := B.inside h
  have a := B.positive
  rw [pressure,div_le_iff₀ w]
  exact ⟨div_nonneg (mul_nonneg (by positivity) (sub_nonneg.mpr d)) w.le,
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)⟩

theorem edge : B.pressure B.R = 0 := by simp [pressure,s]

theorem inside_curvature {r : ℝ} (h : r ∈ Ioc 0 B.R) (c : ℝ) :
    let j := B.insideJet r c
    j.round = B.c ∧ j.cross = B.c ∧
    j.radial = -B.c*B.inner r/(3*B.s-B.inner r) ∧ j.timeSphere = j.radial := by
  obtain ⟨_,_,_,e,w⟩ := B.inside ⟨h.1.le,h.2⟩
  have hr := h.1
  simp only [insideJet,Jet.round,Jet.cross,Jet.radial,Jet.timeSphere]
  refine ⟨?_,?_,?_,?_⟩
  · rw [div_pow,e]; field_simp; ring
  · rw [div_pow,e]; field_simp; ring
  · ring
  unfold accel
  field_simp
  ring

theorem interior {r : ℝ} (h : r ∈ Ioc 0 B.R) (c : ℝ) :
    let j := B.insideJet r c
    j.einstein = Jet.block (3*B.c) 0 0 (B.pressure r) (B.pressure r) ∧
      gauss j.spatial j.speeds = diagonal B.c B.c B.c := by
  obtain ⟨l,b,a,e⟩ := B.inside_curvature h c
  have w := (B.inside ⟨h.1.le,h.2⟩).2.2.2.2
  dsimp only
  rw [Jet.tensor,Jet.gauss_eq,l,b,e,a]
  have q : -2*(-B.c*B.inner r/(3*B.s-B.inner r))-B.c = B.pressure r := by
    rw [pressure]
    field_simp
    ring
  refine ⟨?_,rfl⟩
  simp only [q,insideJet,Jet.momentum,Jet.transport]
  congr 1 <;> linarith only [q]

theorem outside_curvature {r : ℝ} (h : B.R ≤ r) (c : ℝ) :
    let j := B.outsideJet r c
    j.round = 2*B.tide r ∧ j.cross = -B.tide r ∧
    j.radial = 2*B.tide r ∧ j.timeSphere = -B.tide r := by
  obtain ⟨p,d,_,e⟩ := B.outside h
  have w : 0 < B.outer r := by linarith
  simp only [outsideJet,Jet.round,Jet.cross,Jet.radial,Jet.timeSphere,tide]
  refine ⟨?_,?_,?_,?_⟩
  · rw [div_pow,e]; field_simp; ring
  · ring
  · ring
  rw [pull]
  field_simp
  ring

theorem exterior {r : ℝ} (h : B.R ≤ r) (c : ℝ) :
    let j := B.outsideJet r c
    j.ricci = 0 ∧ gauss j.spatial j.speeds = diagonal (2*B.tide r) (-B.tide r) (-B.tide r) := by
  obtain ⟨l,b,a,e⟩ := B.outside_curvature h c
  dsimp only
  rw [Jet.contraction,Jet.gauss_eq,l,b,e,a]
  refine ⟨?_,rfl⟩
  funext i j
  cases i <;> cases j <;> simp [Jet.block,Jet.momentum,Jet.transport,outsideJet] <;> ring

theorem sphere_mass {r : ℝ} (h : B.R ≤ r) (G : ℝ) :
    Jet.mass G r 0 (B.outer r) = B.mass G := by
  obtain ⟨p,_,_,e⟩ := B.outside h
  rw [Jet.mass,e,mass,zero_pow (by decide : 2 ≠ 0),add_zero,sub_sub_cancel,
    mul_div_cancel₀ _ p.ne']
  ring

end SymmetryOrder.Intrinsic.Star.Body
