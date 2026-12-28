import SymmetryOrder.Reaction.Vision

noncomputable section

open Set Topology Filter

namespace SymmetryOrder.Reaction.Cell

/-!
# A causal decoder from inverse periods only

The one-sided derivatives at u are computed using the record up to u.
For exact solutions they give the same data as the two-sided jet.
-/

def left (Y : ℝ → Tri) (t : ℝ) := derivWithin Y (Iic t) t

def leftRate (Y : ℝ → Tri) (t : ℝ) : Tri :=
  (- (left Y t).1 / (Y t).1, - (left Y t).2.1 / (Y t).2.1,
    - (left Y t).2.2 / (Y t).2.2)

def leftQuota (Y : ℝ → Tri) (t : ℝ) :=
  quota (Y t) (leftRate Y t) (left (leftRate Y) t)

def record (Y : ℝ → Tri) (t : ℝ) : Image :=
  (Y t,leftRate Y t,left (leftRate Y) t,left (leftQuota Y) t)

variable {J : Set ℝ} {s : ℝ}

theorem agrees {f g : ℝ → Tri} (e : EqOn f g (Iic s ∩ J)) (o : IsOpen J) :
    EqOn (left f) (left g) (Iic s ∩ J) := by
  intro t ht
  have a : f =ᶠ[𝓝[≤] t] g := by
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (o.mem_nhds ht.2)]
      with u hu h
    exact e ⟨le_trans (mem_Iic.mp hu) (mem_Iic.mp ht.1), h⟩
  exact a.derivWithin_eq (e ht)

theorem causal {Y Z : ℝ → Tri} (o : IsOpen J) (h : s ∈ J) (e : EqOn Y Z (Iic s ∩ J)) :
    record Y s = record Z s := by
  have a : EqOn (leftRate Y) (leftRate Z) (Iic s ∩ J) := by
    intro t ht
    rw [leftRate,leftRate,e ht,agrees e o ht]
  have b : EqOn (leftQuota Y) (leftQuota Z) (Iic s ∩ J) := by
    intro t ht
    rw [leftQuota,leftQuota,e ht,a ht,agrees a o ht]
  have t : s ∈ Iic s ∩ J := ⟨mem_Iic.mpr le_rfl,h⟩
  rw [record,record,e t,a t,agrees a o t,agrees b o t]

theorem left_slope {Y Z : ℝ → Tri} {v : Tri} (o : IsOpen J) (h : s ∈ J)
    (e : EqOn Y Z J) (d : HasDerivAt Z v s) : left Y s = v := by
  have a : Y =ᶠ[𝓝 s] Z := by
    filter_upwards [o.mem_nhds h] with u hu
    exact e hu
  exact (d.congr_of_eventuallyEq a).hasDerivWithinAt.derivWithin (uniqueDiffWithinAt_Iic s)

variable {D : Coupling} {x : ℝ → Phase}

def metric (x : ℝ → Phase) (t : ℝ) := (x t).1

theorem rates {t : ℝ} (d : HasDerivAt x (field D (x t)) t) (v : valid D (x t)) :
    leftRate (metric x) t = (x t).2.1 := by
  have a : left (metric x) t = strain (x t).1 (x t).2.1 :=
    (fstD d).hasDerivWithinAt.derivWithin (uniqueDiffWithinAt_Iic t)
  rw [leftRate,a]
  simp only [metric,strain,neg_mul,neg_neg,mul_div_cancel_right₀ _ v.1.1.ne',
    mul_div_cancel_right₀ _ v.1.2.1.ne',mul_div_cancel_right₀ _ v.1.2.2.ne']

theorem record_eq (o : IsOpen J) (d : ∀ t ∈ J, HasDerivAt x (field D (x t)) t)
    (v : ∀ t ∈ J, valid D (x t)) (h : s ∈ J) :
    record (metric x) s = image x s := by
  have a : EqOn (leftRate (metric x)) (fun t => (x t).2.1) J :=
    fun _ ht => rates (d _ ht) (v _ ht)
  have b (t : ℝ) (ht : t ∈ J) : left (leftRate (metric x)) t = bending x t :=
    (left_slope o ht a (fstD (sndD (d _ ht)))).trans (fstD (sndD (d _ ht))).deriv.symm
  have c : EqOn (leftQuota (metric x)) (fun t => readings D (x t).2.2) J := by
    intro t ht
    rw [leftQuota,a ht,b _ ht]
    exact force_read (d _ ht) (v _ ht)
  have w := sndD (sndD (d s h))
  have k : HasDerivAt (fun t => readings D (x t).2.2) (slopes D (field D (x s)).2.2) s :=
    (derivative_meter D.first w).prodMk
      ((derivative_meter D.second w).prodMk (derivative_meter D.third w))
  rw [record,image,a h,b s h,left_slope o h c k,slope_read o d v h]
  rfl

end SymmetryOrder.Reaction.Cell
