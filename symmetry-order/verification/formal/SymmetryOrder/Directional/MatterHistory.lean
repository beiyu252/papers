import SymmetryOrder.Directional.MatterODE
import SymmetryOrder.Directional.Cauchy
import SymmetryOrder.Directional.View

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

/-!
# A slice determines the coupled history

The path label and its time-dependent observables are different
objects. Separation is required from the set of all times together.
-/

theorem same {p q : Path} {N : ℝ → ℝ} {Λ s t : ℝ}
    (hn : ContinuousOn N [[s,t]])
    (hp : ∀ u ∈ [[s,t]], p.On (N u) Λ u)
    (hq : ∀ u ∈ [[s,t]], q.On (N u) Λ u)
    (e : p.read s = q.read s) : p.read t = q.read t :=
  Response.cauchy (input := 0) (smooth Λ) hn
    (fun u hu => Path.jet (hp u hu)) (fun u hu => Path.jet (hq u hu)) e

structure Sample (Ω : Type*) [MeasurableSpace Ω] (J : Set ℝ) where
  path : Ω → Path
  N : ℝ → ℝ
  Λ : ℝ
  region : OrdConnected J
  clock : ContinuousOn N J
  coupled : ∀ x, ∀ s ∈ J, (path x).On (N s) Λ s
  separate : ∀ x y, (∀ t ∈ J, (path x).read t = (path y).read t) → x = y
  observe : ∀ t ∈ J, Measurable (fun x => (path x).read t)

namespace Sample

variable {Ω : Type*} [MeasurableSpace Ω] {J : Set ℝ} (M : Sample Ω J)

def view : View Ω (Channel → ℝ) J where
  snap s x := (M.path x).read s
  observe s := M.observe _ s.property
  inject s := by
    intro x y h
    apply M.separate
    intro t ht
    have sub := M.region.uIcc_subset s.property ht
    exact same (M.clock.mono sub)
      (fun u hu => M.coupled x u (sub hu)) (fun u hu => M.coupled y u (sub hu)) h

end Sample

end SymmetryOrder.Directional.Berger.Matter
