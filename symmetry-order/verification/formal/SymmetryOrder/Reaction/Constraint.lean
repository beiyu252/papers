import SymmetryOrder.Reaction.Differentials
import SymmetryOrder.Reaction.Regular
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Reaction.Cell

/-!
# Propagating the Einstein constraint instead of imposing it at each time
-/

def defect (D : Coupling) (x : Phase) := pair x.2.1 - density D x.1 x.2.2
def reduced (D : Coupling) (x : Phase) := defect D x / (invVol x.1)^2

theorem velocity (h p : Tri) (e : ℝ) :
    theta h*theta (accel h p e)-inner3 h (accel h p e) =
      -2*theta h*pair h + theta h*e-inner3 h p := by
  simp only [inner3,theta,accel,pair]
  ring

variable {x : ℝ → Phase} {D : Coupling} {t : ℝ}

theorem constraintD (m : HasDerivAt x (field D (x t)) t) :
    HasDerivAt (fun s => defect D (x s)) (-2*theta (x t).2.1*defect D (x t)) t := by
  have y := fstD m
  have h := fstD (sndD m)
  have r := sndD (sndD m)
  have u := squareD h
  have w := sourceD (D := D) (h := (x t).2.1) y r
  convert u.sub w using 1
  simp only [field,velocity,defect]
  ring

theorem stationary (m : HasDerivAt x (field D (x t)) t) (p : positive (x t).1) :
    HasDerivAt (fun s => reduced D (x s)) 0 t := by
  have u := (volumeD (h := (x t).2.1) (fstD m)).pow 2
  convert (constraintD m).div u (pow_ne_zero _ (npos p).ne') using 1
  simp only [Nat.cast_ofNat,Nat.reduceSub,pow_one,Pi.pow_apply]
  rw [show _ - _ = (0:ℝ) by ring,zero_div]

theorem physical {J : Set ℝ} (o : IsOpen J) (j : IsPreconnected J)
    (d : ∀ t ∈ J, HasDerivAt x (field D (x t)) t)
    (p : ∀ t ∈ J, positive (x t).1) {s : ℝ} (hs : s ∈ J)
    (init : valid D (x s)) : ∀ t ∈ J, valid D (x t) := by
  intro t ht
  have a (u : ℝ) (h : u ∈ J) :
      HasDerivAt (fun w => norm2 (x w).2.2) 0 u :=
    isometric (k := (K D (x u).1).v) (sndD (sndD (d _ h)))
  have b := Flow.steady o j a hs ht
  have q : reduced D (x t) = reduced D (x s) :=
    Flow.steady o j (fun u h => stationary (d u h) (p u h)) ht hs
  refine ⟨p _ ht,?_,?_⟩
  · change norm2 (x t).2.2 ≤ 1
    rw [← b]
    exact init.2.1
  · rw [reduced,reduced,defect,defect,init.2.2,sub_self,zero_div,
      div_eq_zero_iff,or_iff_left (pow_ne_zero 2 (npos (p t ht)).ne'),sub_eq_zero] at q
    exact q

theorem local_solution (D : Coupling) {z : Phase} (ok : valid D z) (s : ℝ) :
    ∃ x : ℝ → Phase, x s = z ∧ ∃ J : Set ℝ, IsOpen J ∧ IsPreconnected J ∧ s ∈ J ∧
      (∀ t ∈ J, HasDerivAt x (field D (x t)) t) ∧ ∀ t ∈ J, valid D (x t) := by
  obtain ⟨x,e,δ,q,k⟩ := exists_local D z s
  let I := Ioo (s-δ) (s+δ)
  have hi : s ∈ I := ⟨by linarith,by linarith⟩
  have d (t : ℝ) (h : t ∈ I) := Flow.remove k (fun _ _ => rfl) h
  have c := (d s hi).continuousAt.fst
  have hp : positive (x s).1 := e.symm ▸ ok.1
  have ne : ∀ᶠ t in 𝓝 s, t ∈ I ∧ positive (x t).1 := by
    filter_upwards [isOpen_Ioo.mem_nhds hi,c.fst.preimage_mem_nhds (lt_mem_nhds hp.1),
      c.snd.fst.preimage_mem_nhds (lt_mem_nhds hp.2.1),
      c.snd.snd.preimage_mem_nhds (lt_mem_nhds hp.2.2)] with u h a b v
    exact ⟨h,a,b,v⟩
  obtain ⟨ε,he,h⟩ := Metric.eventually_nhds_iff_ball.mp ne
  have w : IsPreconnected (Metric.ball s ε) := (convex_ball s ε).isPreconnected
  have b : s ∈ Metric.ball s ε := Metric.mem_ball_self he
  have sol : ∀ t ∈ Metric.ball s ε, HasDerivAt x (field D (x t)) t :=
    fun t ht => d t (h _ ht).1
  exact ⟨x,e,_,Metric.isOpen_ball,w,b,sol,physical Metric.isOpen_ball w sol
    (fun _ ht => (h _ ht).2) b (e.symm ▸ ok)⟩

end SymmetryOrder.Reaction.Cell
