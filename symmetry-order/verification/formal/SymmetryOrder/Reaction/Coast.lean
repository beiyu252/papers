import SymmetryOrder.Reaction.Orbit
import Mathlib.Analysis.Calculus.Darboux

noncomputable section

open Set Real Topology Filter

namespace SymmetryOrder.Reaction.Closed

/-!
# Solving for the scale, without assuming continuity of the speed

The normal equation is independent of the unknown acceleration.
The full spatial equations will be checked only after solving.
-/

def atJet (a v g : ℝ) (i j : Directional.Berger.Index) :=
  let d := g/a-(v/a)^2
  let R := Directional.Berger.ric (v/a) (v/a) (1/a) (2/a) d d (-v/a^2) (-2*v/a^2)
  R i j - (-R .T .T+R .X .X+R .Y .Y+R .Z .Z)/2 * Directional.Berger.diagonal (-1) 1 1 i j

theorem normal_jet (a v g : ℝ) :
    atJet a v g .T .T = 3*(1+v^2)/a^2 := by
  simp only [atJet,Directional.Berger.tensor,Directional.Berger.diagonal]
  ring

theorem free_jet (a v : ℝ) : atJet a v 0 = einstein a v := by
  funext i j
  simp only [atJet,zero_div,zero_sub,einstein,ricci]

theorem darboux {J : Set ℝ} (j : IsPreconnected J) {a v : ℝ → ℝ}
    (d : ∀ x ∈ J, HasDerivAt a (v x) x)
    (q : ∀ x ∈ J, ∀ y ∈ J, (v x)^2 = (v y)^2) {s t : ℝ}
    (hs : s ∈ J) (ht : t ∈ J) : v s = v t := by
  have h := j.ordConnected.image_hasDerivWithinAt
    (f := a) (f' := v) (fun x hx => (d x hx).hasDerivWithinAt)
  have b (x : ℝ) (hx : x ∈ J) (y : ℝ) (hy : y ∈ J) (k : v x ≤ v y) : v x = v y := by
    rcases eq_or_eq_neg_of_sq_eq_sq _ _ (q x hx y hy) with e|e
    · exact e
    have a : (0:ℝ) ∈ v '' J :=
      h.out (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) ⟨by linarith,by linarith⟩
    obtain ⟨u,hu,e'⟩ := a
    nlinarith [q x hx u hu]
  rcases le_total (v s) (v t) with w|w
  · exact b s hs t ht w
  exact (b t ht s hs w).symm

namespace Orbit

variable {J : Set ℝ} (F : Orbit J) {s t : ℝ}

theorem coasts (hs : s ∈ J) (ht : t ∈ J) : F.speed s = F.speed t := by
  apply darboux F.interval F.kinematics _ hs ht
  intro x hx y hy
  have a := F.longitudinal hx hx 0 1 0
  have b := F.longitudinal hx hy 0 1 0
  linarith

theorem affine (hs : s ∈ J) (ht : t ∈ J) :
    F.scale t = F.scale s + F.speed s*(t-s) := by
  have e (r : ℝ) (h : r ∈ J) :
      HasDerivAt (fun x => F.scale x - F.speed s*x) 0 r := by
    convert (F.kinematics _ h).sub ((hasDerivAt_id' r).const_mul (F.speed s)) using 1
    rw [F.coasts h hs,mul_one,sub_self]
  have a := Flow.steady F.region F.interval e ht hs
  linarith

theorem acceleration (ht : t ∈ J) : HasDerivAt F.speed 0 t := by
  refine (hasDerivAt_const t (F.speed t)).congr_of_eventuallyEq ?_
  filter_upwards [F.region.mem_nhds ht] with u h
  exact F.coasts h ht

theorem solved (ht : t ∈ J) :
    let a := F.scale t
    let r := F.spin t
    let p := (stress a).mean r
    atJet a (F.speed t) (deriv F.speed t) =
      Directional.Berger.diagonal ((rho a).mean r) p p := by
  dsimp only
  rw [(F.acceleration ht).deriv,free_jet,contraction]
  simp only [rho,stress,axis,Meter.mean,inner3,zero_mul,zero_add,F.sign ht]
  congr 1 <;> ring

end Orbit
end SymmetryOrder.Reaction.Closed
