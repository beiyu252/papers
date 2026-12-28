import SymmetryOrder.Intrinsic.VacuumScan

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Body

open Directional.Berger Index

/-!
# Spheres at arbitrary radial spacing and lapse

R is areal radius and J the spherical jet. No mass is one of the
geometric inputs. The two kinematic tests work in the original
coordinates, independently of the units of either clock or label.
-/

structure Line where
  R : ℝ → ℝ
  J : ℝ → Jet

namespace Line

variable (P : Line)

def marked (s : ℝ) := 0 < P.R s ∧ (P.J s).l = 1/(P.R s)^2

def motion (s d x y : ℝ) :=
  HasDerivAt P.R (d*P.R s) s ∧
  HasDerivAt (fun r => (P.J r).u) x s ∧
  HasDerivAt (fun r => (P.J r).b) y s

def along (s A : ℝ) := 0 < A ∧ P.marked s ∧
  P.motion s (A*(P.J s).b) (A*(P.J s).Xu) (A*(P.J s).Xb)

def clock (s N : ℝ) := 0 < N ∧ P.marked s ∧
  P.motion s (N*(P.J s).u) (N*(P.J s).Tu) (N*(P.J s).Tb)

def value (G : ℝ) := Jet.read G P.R (fun r => (P.J r).u) (fun r => (P.J r).b)

def shell (G A s : ℝ) :=
  let j := P.J s
  A*P.R s^3*(j.b*j.einstein T T-j.u*j.einstein X T)/(2*G)

def power (G N s : ℝ) :=
  let j := P.J s
  N*P.R s^3*(j.b*j.einstein T X-j.u*j.einstein X X)/(2*G)

theorem radial {A s : ℝ} (h : P.along s A) (G : ℝ) :
    HasDerivAt (P.value G) (P.shell G A s) s := by
  obtain ⟨_,⟨p,l⟩,r,x,y⟩ := h
  unfold shell value
  dsimp only
  rw [← (P.J s).radial_eq]
  convert Jet.differentiate r x y G using 1
  rw [Jet.round,Jet.dX,l]
  congr 1
  field_simp
  ring

theorem temporal {N t : ℝ} (h : P.clock t N) (G : ℝ) :
    HasDerivAt (P.value G) (P.power G N t) t := by
  obtain ⟨_,⟨p,l⟩,r,x,y⟩ := h
  unfold power value
  dsimp only
  rw [← (P.J t).time]
  convert Jet.differentiate r x y G using 1
  rw [Jet.round,Jet.dT,l]
  congr 1
  field_simp
  ring

theorem exterior {N t : ℝ} (h : P.clock t N) (v : Tidal.emptyOrbit (P.J t)) (G : ℝ) :
    HasDerivAt (P.value G) 0 t := by
  have a := P.temporal h G
  simpa only [power,v.2.1,v.2.2.2,mul_zero,sub_zero,zero_div] using a

end Line
end SymmetryOrder.Intrinsic.Spherical.Body
