import SymmetryOrder.Rate.Selection
import SymmetryOrder.Rate.Forecast
import SymmetryOrder.Rate.Gate
import SymmetryOrder.Gravity.GasFromTracks

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate

open Radial Radial.Kinetic

/-!
# End-to-end forecast from tracks to rates and the least sweep

No later signal, velocity or mass is provided as a datum for the
right-hand sides. Source equations at both events, label tracking,
geodesic motion and the time-slice condition are separate hypotheses.
-/

variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D}
    {ι : Type*} [Fintype ι] (b : Gas ι)
    {G r t : ℝ} {a : ℝ → ℝ} {E : ι → ℝ → ℝ} {J : Set ℝ}

theorem predict (L : Link P Q U) (hg : 0 < G)
    (ho : IsOpen J) (hc : IsPreconnected J)
    (hf : ∀ i z, z ∈ J → FreeAt a (E i) (b.m i) z) (hr : r ∈ J) (ht : t ∈ J)
    (hk : ∀ i, b.k i = a r * √(momentumSq (hf i r hr).p))
    (h₀ : b.normal a E G r) (h₁ : b.normal a E G t)
    {α β : ι → Type*} [∀ i, Fintype (α i)] [∀ i, Fintype (β i)]
    (e : ∀ i, α i ≃ β i) (u : ∀ i, α i → ℝ) (v : ∀ i, β i → ℝ)
    (h : ∀ i x, u i x = v i (e i x)) (hu : ∀ i, b.count r i = ∑ x, u i x)
    (hv : ∀ i, b.count t i = ∑ x, v i x)
    (ha : a r ≤ a t) (hp : 0 < reference Q (deriv a r)) :
    let i := reference Q (deriv a r)
    let x := a t / a r
    let M := b.forecast r (a t)
    let c := 1+(deriv a r)^2
    let S := U.even (deriv a t)
    let T := Q.even (deriv a r)
    let m := a t*(1+(deriv a t)^2)/(2*G)
    let W := Directions.low (fun w : Ripple.family => Ripple.mass m w.val) (Icc 0 π)
    0 < M ∧ S = a t*i/(2*G*M) ∧
    (deriv a t)^2 = 2*G*M/a t-1 ∧ x*T ≤ S ∧ S ≤ x^2*T ∧
    W = ENNReal.ofReal (wholeRead G (a t) i S) ∧ W = ENNReal.ofReal (2*M) ∧
    (∃ y ∈ Icc (a r*√c) (a r*c), a t ≤ y ∧
      ∀ z > 0, (∃ v : ℝ, z*(1+v^2) = 2*G*b.forecast r z) ↔ z ≤ y) := by
  have f := b.source_from_tracks ho hc hf hr hr hk h₀
  have g := b.source_from_tracks ho hc hf hr ht hk h₁
  have d := b.tracking e u v h hu hv
  obtain ⟨m,p,q,j,k,_⟩ := forecast b L hg f g d ha hp
  have ht' := h₁.1
  have z : a t*(1+(deriv a t)^2) = 2*G*b.forecast r (a t) := by
    rw [q]
    field_simp
    ring
  obtain ⟨w,ww,_⟩ := Ripple.result L hp hg ht' (deriv a t)
  obtain ⟨y,hy,_,_,_,a'⟩ := gate b hg f
  refine ⟨m,p,q,j,k,w,ww.trans (congrArg ENNReal.ofReal ?_),
    y,hy,(a' _ ht').mp ⟨_,z⟩,a'⟩
  rw [z]
  field_simp

end SymmetryOrder.Rate
