import SymmetryOrder.Reaction.Cell
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Mul

noncomputable section

namespace SymmetryOrder.Reaction

open Set Real

section Projections

variable {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedSpace ℝ E] [NormedSpace ℝ F]
    {f : ℝ → E × F} {v : E × F} {t : ℝ}

theorem fstD (h : HasDerivAt f v t) : HasDerivAt (fun s => (f s).1) v.1 t :=
  (ContinuousLinearMap.fst ℝ E F).hasFDerivAt.comp_hasDerivAt t h

theorem sndD (h : HasDerivAt f v t) : HasDerivAt (fun s => (f s).2) v.2 t :=
  (ContinuousLinearMap.snd ℝ E F).hasFDerivAt.comp_hasDerivAt t h

end Projections

variable {f g : ℝ → Tri} {v w : Tri} {t : ℝ}

theorem dotD (p : HasDerivAt f v t) (q : HasDerivAt g w t) :
    HasDerivAt (fun s => inner3 (f s) (g s)) (inner3 v (g t)+inner3 (f t) w) t := by
  convert (((fstD p).mul (fstD q)).add ((fstD (sndD p)).mul (fstD (sndD q)))).add
    ((sndD (sndD p)).mul (sndD (sndD q))) using 1
  unfold inner3
  ring

theorem lengthD (p : HasDerivAt f v t) :
    HasDerivAt (fun s => norm2 (f s)) (2*inner3 (f t) v) t := by
  simpa only [norm2,inner_symm v (f t),two_mul] using dotD p p

theorem isometric {k : Tri} (p : HasDerivAt f (turn k (f t)) t) :
    HasDerivAt (fun s => norm2 (f s)) 0 t := by
  simpa only [(perpendicular k (f t)).2,mul_zero] using lengthD p

namespace Cell

variable {D : Coupling} {h : Tri}

theorem volumeD (p : HasDerivAt f (strain (f t) h) t) :
    HasDerivAt (fun s => invVol (f s)) (-theta h * invVol (f t)) t := by
  convert (((fstD p).mul (fstD (sndD p))).mul (sndD (sndD p))) using 1
  simp only [strain,theta,invVol,Pi.mul_apply]
  ring

theorem squareD (p : HasDerivAt f v t) :
    HasDerivAt (fun s => pair (f s)) (theta (f t)*theta v-inner3 (f t) v) t := by
  have a := fstD p
  have b := fstD (sndD p)
  have c := sndD (sndD p)
  convert ((a.mul b).add (b.mul c)).add (c.mul a) using 1
  simp only [theta,inner3]
  ring

theorem derivative_meter (P : Meter) (p : HasDerivAt f v t) :
    HasDerivAt (fun s => P.mean (f s)) (inner3 P.v v) t := by
  simpa [Meter.mean,inner3] using
    ((dotD (hasDerivAt_const t P.v) p).const_add P.a)

theorem derivative_K (D : Coupling) (p : HasDerivAt f v t) (q : HasDerivAt g w t) :
    HasDerivAt (fun s => cell D (f s) (g s))
      (inner3 v (D.first.mean (g t),D.second.mean (g t),D.third.mean (g t)) +
       inner3 (K D (f t)).v w) t := by
  simp only [expansion]
  have a := (fstD p).mul (derivative_meter D.first q)
  have b := (fstD (sndD p)).mul (derivative_meter D.second q)
  have c := (sndD (sndD p)).mul (derivative_meter D.third q)
  convert (((derivative_meter D.rest q).add a).add b).add c using 1
  simp only [K,inner3,Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  ring

theorem device_work (p : HasDerivAt f (strain (f t) h) t)
    (q : HasDerivAt g (turn (K D (f t)).v (g t)) t) :
    HasDerivAt (fun s => cell D (f s) (g s))
      (inner3 (strain (f t) h)
        (D.first.mean (g t),D.second.mean (g t),D.third.mean (g t))) t := by
  simpa only [(perpendicular (K D (f t)).v (g t)).1,add_zero] using derivative_K D p q

theorem sourceD (p : HasDerivAt f (strain (f t) h) t)
    (q : HasDerivAt g (turn (K D (f t)).v (g t)) t) :
    HasDerivAt (fun s => density D (f s) (g s))
      (-theta h * density D (f t) (g t) - inner3 h (pressure D (f t) (g t))) t := by
  convert (volumeD p).mul (device_work p q) using 1
  rw [mul_assoc,work_pairing,density,sub_eq_add_neg]

end Cell
end SymmetryOrder.Reaction
