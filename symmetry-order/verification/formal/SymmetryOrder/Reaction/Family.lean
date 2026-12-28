import SymmetryOrder.Reaction.Past
import SymmetryOrder.Directional.View

noncomputable section

open Set MeasureTheory

namespace SymmetryOrder.Reaction.Cell

/-!
# Distinguishability is proved for a family of actual solutions

Only equality on the *whole* interval identifies two history labels
by definition. Nothing requires that one time slice separate them.
-/

structure Family (D : Coupling) (J : Set ℝ) (Ω : Type*) [MeasurableSpace Ω] where
  path : Ω → ℝ → Phase
  port : Ω → ℝ → Phase
  region : IsOpen J
  interval : IsPreconnected J
  evolves : ∀ a, Flow.motion J (field D) (path a) (port a)
  isolated : ∀ a, Flow.closed J (port a)
  periods : ∀ a t, t ∈ J → positive (path a t).1
  initial : ∀ a, ∃ s ∈ J, valid D (path a s)
  observable : ∀ t ∈ J, Measurable (fun a => path a t)
  extensional : ∀ a b, EqOn (path a) (path b) J → a = b

namespace Family

variable {D : Coupling} {J : Set ℝ} {Ω : Type*} [MeasurableSpace Ω]
  (F : Family D J Ω) {t s : ℝ}

theorem derivative (a : Ω) (h : t ∈ J) :
    HasDerivAt (F.path a) (field D (F.path a t)) t :=
  Flow.remove (F.evolves a) (F.isolated a) h

theorem admissible (a : Ω) : ∀ t ∈ J, valid D (F.path a t) := by
  obtain ⟨s,h,k⟩ := F.initial a
  exact physical F.region F.interval (fun _ ht => F.derivative a ht) (F.periods a) h k

theorem restore (a : Ω) (h : t ∈ J) {w : Tri}
    (q : wedge (arm D w).v (K D (F.path a t).1).v ≠ 0) :
    identify D w (record (metric (F.path a)) t) = F.path a t := by
  have d := fun u hu => F.derivative a (t := u) hu
  rw [record_eq F.region d (F.admissible a) h]
  exact reconstruction F.region d (F.admissible a) h q

theorem separate {a b : Ω} (h : t ∈ J) (q : responsive D (F.path a t).1)
    (e : record (metric (F.path a)) t = record (metric (F.path b)) t) : a = b := by
  obtain ⟨w,u⟩ := q
  have v : (F.path a t).1 = (F.path b t).1 := congrArg (fun z : Image => z.1) e
  have f := F.restore a h u
  rw [v] at u
  rw [e,F.restore b h u] at f
  exact F.extensional b a (history F.region F.interval (F.evolves b) (F.evolves a)
    (F.isolated b) (F.isolated a) h f) |>.symm

theorem past {a b : Ω} (e : EqOn (metric (F.path a)) (metric (F.path b)) (Iic s ∩ J))
    (seen : ∃ t ∈ Iic s ∩ J, responsive D (F.path a t).1) : a = b := by
  obtain ⟨t,ht,q⟩ := seen
  exact F.separate ht.2 q (causal F.region ht.2
    (e.mono (by
      intro u hu
      exact ⟨mem_Iic.mpr (le_trans (mem_Iic.mp hu.1) (mem_Iic.mp ht.1)),hu.2⟩)))

theorem borel (h : t ∈ J) :
    Measurable (fun a => record (metric (F.path a)) t) := by
  have e : (fun a => record (metric (F.path a)) t) =
      (fun a => ((F.path a t).1,(F.path a t).2.1,(field D (F.path a t)).2.1,
        slopes D (field D (F.path a t)).2.2)) := by
    funext a
    have d := fun u hu => F.derivative a (t := u) hu
    rw [record_eq F.region d (F.admissible a) h,image,slope_read F.region d (F.admissible a) h,
      bending,(fstD (sndD (d t h))).deriv]
  have sl : Continuous (slopes D) := by
    unfold slopes inner3
    fun_prop
  have a := F.observable t h
  have u := (regular D).continuous.measurable.comp a
  rw [e]
  exact a.fst.prodMk (a.snd.fst.prodMk (u.snd.fst.prodMk (sl.measurable.comp u.snd.snd)))

def visibility (F : Family D J Ω) (t : ℝ) := ∀ a, responsive D (F.path a t).1

def view {I : Type*} (clock : I → ℝ) (inJ : ∀ i, clock i ∈ J)
    (q : ∀ i, F.visibility (clock i)) : Directional.View Ω Image I where
  snap i a := record (metric (F.path a)) (clock i)
  observe i := F.borel (inJ i)
  inject i := fun a _ e => F.separate (inJ i) (q i a) e

end Family
end SymmetryOrder.Reaction.Cell
