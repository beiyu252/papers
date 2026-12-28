import SymmetryOrder.Reaction.CloudMass
import SymmetryOrder.Reaction.Latitude

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Cloud

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust

/-!
# Polarized freely falling sources, no imposed body energy

Particle count per unit comoving label is independent of the
metric. The Hamiltonian per particle is independent of volume.
-/

def count (x : ℝ) := shape x^2*slope x
def number (c t x : ℝ) := count x / (4*π*(body c).A t x*(body c).R t x^2)
def unit (G : ℝ) := 2/(3*G)
def atom (G : ℝ) := axis (2*unit G) (unit G)
def spin (G u z t : ℝ) := circle u z (2*unit G*t)
def factor (z : ℝ) := √(2+z)

theorem bound {u z : ℝ} (p : u^2+z^2 ≤ 1) :
    0 < factor z ∧ (factor z)^2 = 2+z := by
  have h : 0 < 2+z := by nlinarith [sq_nonneg u]
  exact ⟨Real.sqrt_pos.mpr h,sq_sqrt h.le⟩

theorem legal {u z : ℝ} (p : u^2+z^2 ≤ 1) (G t : ℝ) : ball (spin G u z t) := by
  rwa [ball,spin,spin_size]

theorem precession (G u z t : ℝ) :
    HasDerivAt (spin G u z) (turn (atom G).v (spin G u z t)) t := by
  have d : HasDerivAt (fun t => 2*unit G*t) (2*unit G) t := by
    simpa only [mul_one] using (hasDerivAt_id' t).const_mul (2*unit G)
  exact precess u z d

theorem nontrivial {G u : ℝ} (g : 0 < G) (a : u ≠ 0) (z t : ℝ) :
    deriv (spin G u z) t ≠ 0 := by
  rw [(precession G u z t).deriv]
  exact spin_changes a (show unit G ≠ 0 by unfold unit; positivity) _ _

theorem pressureless (G : ℝ) (r : Tri) (N V : ℝ) :
    HasDerivAt (fun _ : ℝ => N*(atom G).mean r) 0 V := hasDerivAt_const _ _

variable {G u z c t x : ℝ}

theorem conservation (h : 0 < time c t) (k : 0 < x) :
    4*π*(body c).A t x*(body c).R t x^2 * number c t x = count x := by
  obtain ⟨r,a⟩ := Dust.geometry h k
  exact mul_div_cancel₀ _ (show 4*π*A (time c t) x*R (time c t) x^2 ≠ 0 by positivity)

theorem source (g : 0 < G) (h : 0 < time c t) (k : 0 < x) :
    8*π*G*number c t x*unit G = Dust.rho (time c t) x := by
  obtain ⟨r,a⟩ := Dust.geometry h k
  have w := (positive h x).1
  have y := shape_pos k
  simp only [number,count,body,Dust.rho,unit,R,U]
  rw [← cube h x]
  field_simp
  ring

theorem field (g : 0 < G) (p : u^2+z^2 ≤ 1) (h : 0 < time (factor z) t) (k : 0 < x) :
    let c := factor z
    let e := number c t x * (atom G).mean (spin G u z t)
    ((body c).J t x).einstein = Jet.block (8*π*G*e) 0 0 0 0 := by
  dsimp only
  have a : (atom G).mean (spin G u z t) = unit G * (factor z)^2 := by
    rw [atom,spin,spin_mean,(bound p).2]
    ring
  change (rescale _ _).einstein = _
  rw [tensor h k 0,a,← source g h k]
  congr 1
  ring

theorem energy (g : 0 < G) (p : u^2+z^2 ≤ 1) (h : 0 < time (factor z) t) :
    (body (factor z)).energy G t = (2+z)*standard G := by
  rw [net h g,(bound p).2]

end SymmetryOrder.Reaction.Cloud
