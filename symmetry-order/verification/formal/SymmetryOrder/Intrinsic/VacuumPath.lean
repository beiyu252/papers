import SymmetryOrder.Intrinsic.Sounding

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Tidal

/-!
# Moving through a spherical vacuum

Paths need not follow an observer or a spacelike scan. Only the
kinematic chain rules for R, u and b are imposed along them.
The pointwise identity for the measured mass is proved separately.
-/

def charge (G : ℝ) (e : Event) := Jet.mass G e.R (e.R*e.j.u) (e.R*e.j.b)

def travels (f : ℝ → Event) (s : ℝ) : Prop :=
  let j := (f s).j
  ∃ a b : ℝ,
    HasDerivAt (fun y => (f y).R) ((a*j.u+b*j.b)*(f s).R) s ∧
    HasDerivAt (fun y => (f y).j.u) (a*j.Tu+b*j.Xu) s ∧
    HasDerivAt (fun y => (f y).j.b) (a*j.Tb+b*j.Xb) s

variable {f : ℝ → Event} {s : ℝ}

theorem path_rate (t : travels f s) :
    ∃ a b : ℝ, HasDerivAt (fun y => (f y).R)
        ((a*(f s).j.u+b*(f s).j.b)*(f s).R) s ∧
      HasDerivAt (fun y => (f y).j.round) (a*(f s).j.dT+b*(f s).j.dX) s := by
  obtain ⟨a,b,r,x,y⟩ := t
  refine ⟨a,b,r,?_⟩
  have e : (fun t => (f t).j.round) =
      angularSignal (fun t => (f t).R) (fun t => (f t).j.u) (fun t => (f t).j.b) := by
    funext t
    rw [Jet.round,(f t).length,angularSignal]
  rw [e]
  convert rate (f s).pos r x y using 1
  rw [Jet.dT,Jet.dX,(f s).length]
  ring

theorem path_const (t : travels f s) (h : emptyOrbit (f s).j) (G : ℝ) :
    HasDerivAt (fun y => charge G (f y)) 0 s := by
  obtain ⟨a,b,r,x⟩ := path_rate t
  have e : (fun y => charge G (f y)) =
      (fun y => (f y).R^3*(f y).j.round/(2*G)) := by
    funext y
    exact (f y).j.form (f y).pos (f y).length G
  rw [e]
  have j := (((r.pow 3).mul x).div_const (2*G))
  convert j using 1
  simp only [Pi.pow_apply,Nat.cast_ofNat,(propagation h).1,(propagation h).2]
  ring

theorem endpoints {J : Set ℝ} (o : IsOpen J) (c : IsPreconnected J)
    (m : ∀ s ∈ J, travels f s) (v : ∀ s ∈ J, emptyOrbit (f s).j)
    (G : ℝ) {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) :
    charge G (f s) = charge G (f t) :=
  o.is_const_of_deriv_eq_zero (f := fun y => charge G (f y)) c
    (fun x hx => (path_const (m x hx) (v x hx) G).differentiableAt.differentiableWithinAt)
    (fun x hx => (path_const (m x hx) (v x hx) G).deriv) hs ht

structure Region (X : Type*) where
  chart : X → Event
  vacuum : ∀ x, emptyOrbit (chart x).j
  connected : ∀ x y, ∃ (f : ℝ → X) (J : Set ℝ), IsOpen J ∧ IsPreconnected J ∧
    (∀ s ∈ J, travels (chart ∘ f) s) ∧ x ∈ f '' J ∧ y ∈ f '' J

theorem across {X : Type*} (D : Region X) (G : ℝ) (x y : X) :
    charge G (D.chart x) = charge G (D.chart y) := by
  obtain ⟨f,J,o,c,m,⟨s,hs,rfl⟩,⟨t,ht,rfl⟩⟩ := D.connected x y
  exact endpoints o c m (fun z _ => D.vacuum (f z)) G hs ht

end SymmetryOrder.Intrinsic.Spherical.Tidal
