import SymmetryOrder.Reaction.Tensor
import SymmetryOrder.Reaction.Cross

noncomputable section

open Set Topology Filter

namespace SymmetryOrder.Reaction.Cell

/-!
# Decoding a geometric record

The receiver uses the metric, proper rates and their derivatives.
No pressure or spin readout is passed as a separate argument.
-/

def arm (D : Coupling) (w : Tri) : Meter :=
  ⟨w.1*D.first.a + w.2.1*D.second.a + w.2.2*D.third.a,
   w.1 • D.first.v + w.2.1 • D.second.v + w.2.2 • D.third.v⟩

def quota (y h d : Tri) : Tri :=
  let p := measured h d
  (p.1/(invVol y*y.1),p.2.1/(invVol y*y.2.1),p.2.2/(invVol y*y.2.2))

def bending (x : ℝ → Phase) (t : ℝ) := deriv (fun s => (x s).2.1) t
def infer (x : ℝ → Phase) (t : ℝ) := quota (x t).1 (x t).2.1 (bending x t)

abbrev Image := Tri × Tri × Tri × Tri

def image (x : ℝ → Phase) (t : ℝ) : Image :=
  ((x t).1,(x t).2.1,bending x t,deriv (infer x) t)

def responsive (D : Coupling) (y : Tri) :=
  ∃ w, wedge (arm D w).v (K D y).v ≠ 0

def identify (D : Coupling) (w : Tri) (z : Image) : Phase :=
  let P := K D z.1
  let A := arm D w
  (z.1,z.2.1,recover P.v A.v (pair z.2.1/invVol z.1 - P.a)
    (inner3 w (quota z.1 z.2.1 z.2.2.1) - A.a) (inner3 w z.2.2.2))

def readings (D : Coupling) (r : Tri) : Tri :=
  (D.first.mean r,D.second.mean r,D.third.mean r)
def slopes (D : Coupling) (u : Tri) : Tri :=
  (inner3 D.first.v u,inner3 D.second.v u,inner3 D.third.v u)

theorem mix (D : Coupling) (w r u : Tri) :
    inner3 w (readings D r) - (arm D w).a = inner3 (arm D w).v r ∧
    inner3 w (slopes D u) = inner3 (arm D w).v u := by
  simp [readings,slopes,inner3,Meter.mean,arm]
  constructor <;> ring

variable {D : Coupling} {x : ℝ → Phase} {s : ℝ} {J : Set ℝ}

theorem force_read (d : HasDerivAt x (field D (x s)) s) (v : valid D (x s)) :
    infer x s = readings D (x s).2.2 := by
  have b : bending x s = (field D (x s)).2.1 := (fstD (sndD d)).deriv
  have n := npos v.1
  rw [infer,b,quota,observed _ _ v]
  simp only [pressure,readings,mul_div_cancel_left₀ _ (mul_pos n v.1.1).ne',
    mul_div_cancel_left₀ _ (mul_pos n v.1.2.1).ne',
    mul_div_cancel_left₀ _ (mul_pos n v.1.2.2).ne']

theorem slope_read (o : IsOpen J) (d : ∀ t ∈ J, HasDerivAt x (field D (x t)) t)
    (v : ∀ t ∈ J, valid D (x t)) (h : s ∈ J) :
    deriv (infer x) s = slopes D (field D (x s)).2.2 := by
  have w := sndD (sndD (d s h))
  have k : HasDerivAt (fun t => readings D (x t).2.2) (slopes D (field D (x s)).2.2) s :=
    (derivative_meter D.first w).prodMk
      ((derivative_meter D.second w).prodMk (derivative_meter D.third w))
  refine (k.congr_of_eventuallyEq ?_).deriv
  filter_upwards [o.mem_nhds h] with u hu
  exact force_read (d _ hu) (v _ hu)

theorem reconstruction (o : IsOpen J) (d : ∀ t ∈ J, HasDerivAt x (field D (x t)) t)
    (v : ∀ t ∈ J, valid D (x t)) (h : s ∈ J)
    {w : Tri} (p : wedge (arm D w).v (K D (x s).1).v ≠ 0) :
    identify D w (image x s) = x s := by
  have f := force_read (d _ h) (v _ h)
  have e : pair (x s).2.1/invVol (x s).1 - (K D (x s).1).a =
      inner3 (K D (x s).1).v (x s).2.2 := by
    rw [(v s h).2.2,density,mul_div_cancel_left₀ _ (npos (v s h).1).ne',
      cell,Meter.mean,add_sub_cancel_left]
  have g := mix D w (x s).2.2 (field D (x s)).2.2
  unfold infer at f
  simp only [identify,image,e,f,slope_read o d v h,g.1,g.2]
  exact congrArg (fun r => ((x s).1,(x s).2.1,r)) (determined p (x s).2.2)

end SymmetryOrder.Reaction.Cell
