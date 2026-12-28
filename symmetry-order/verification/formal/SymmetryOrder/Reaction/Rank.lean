import SymmetryOrder.Reaction.Branches
import SymmetryOrder.Reaction.Pipeline

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Reaction.Cell

open FrameTest

/-!
# A necessary and sufficient test, uniform over local histories

The criterion uses only device constants and the three inverse
periods. The negative direction concerns a single causal jet,
not two complete past intervals.
-/

variable {D : Coupling} {J : Set ℝ} {Ω : Type*} [MeasurableSpace Ω]

theorem force_frame {r s : Tri} (t : det D.first.v D.second.v D.third.v ≠ 0)
    (h : readings D r = readings D s) : r = s := by
  apply complete t
  simpa [readings,Meter.mean,frame] using h

theorem Family.sharp (F : Family D J Ω) {a b : Ω} {t : ℝ} (h : t ∈ J)
    (p : rankTest D (F.path a t).1)
    (e : record (metric (F.path a)) t = record (metric (F.path b)) t) : a = b := by
  rcases p with k | k
  · exact F.separate h k e
  have x := F.derivative a h
  have y := F.derivative b h
  have f := force_read x (F.admissible a _ h)
  have g := force_read y (F.admissible b _ h)
  rw [infer,bending,(fstD (sndD x)).deriv] at f
  rw [infer,bending,(fstD (sndD y)).deriv] at g
  rw [F.recorded a h,F.recorded b h] at e
  simp only [stamp,Prod.mk.injEq] at e
  rw [e.1,e.2.1,e.2.2.1,g] at f
  have z : F.path a t = F.path b t := Prod.ext e.1 (Prod.ext e.2.1 (force_frame k f.symm))
  exact F.extensional a b (history F.region F.interval (F.evolves a) (F.evolves b)
    (F.isolated a) (F.isolated b) h z)

def universal (D : Coupling) (y : Tri) :=
  ∀ (J : Set ℝ) (F : Family D J Bool) (t : ℝ), t ∈ J → (F.path true t).1 = y →
    record (metric (F.path true)) t ≠ record (metric (F.path false)) t

theorem iff_test {y : Tri} (p : positive y) : universal D y ↔ rankTest D y := by
  constructor
  · intro h
    by_contra u
    obtain ⟨J,F,w,z,_,_,e⟩ := realize_blind p u
    exact h J F 0 w z e
  intro k J F t h x e
  have v := F.sharp h (show rankTest D (F.path true t).1 by rw [x]; exact k) e
  contradiction

namespace Family

variable (F : Family D J Ω)

def fullRecord {I : Type*} (clock : I → ℝ) (inJ : ∀ i, clock i ∈ J)
    (rank : ∀ i a, rankTest D (F.path a (clock i)).1) : Directional.View Ω Image I where
  snap i a := record (metric (F.path a)) (clock i)
  observe i := F.borel (inJ i)
  inject i := fun a _ e => F.sharp (inJ i) (rank i a) e

attribute [local instance] separated

theorem rank_law [StandardBorelSpace Ω] {I : Type*} (clock : I → ℝ) (inJ : ∀ i, clock i ∈ J)
    (rank : ∀ i a, rankTest D (F.path a (clock i)).1)
    (p r : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure r]
    (i j : I) (s t : Sample) (a l b c m d : ℝ) :
    let M := F.fullRecord clock inJ rank
    total (M.instrument p r i) s a l b = total (M.instrument p r j) t c m d :=
  all_laws (F.fullRecord clock inJ rank) p r i j s t a l b c m d

end Family
end SymmetryOrder.Reaction.Cell
