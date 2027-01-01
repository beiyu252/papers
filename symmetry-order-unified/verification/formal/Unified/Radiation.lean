import Unified.FLRWModes
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-! A regular expanding slab with a(t)=1+t. The pure momentum solutions
are explicit at every positive frequency, not just at the endpoints. -/
noncomputable section
namespace Unified.Radiation
open Set Slab FLRW Real

def scale (t : ℝ) := 1+t
def last := 2*Real.pi
def ratio := scale last

theorem last_pos : 0 < last := mul_pos (by norm_num) pi_pos
theorem growth : 1 < ratio := lt_add_of_pos_right 1 last_pos
theorem scale_pos (t : ℝ) (ht : t ∈ Icc 0 last) : 0 < scale t :=
  add_pos_of_pos_of_nonneg one_pos ht.1

def pulse (w m t : ℝ) : Plane :=
  (m*(sin (w*t)/w)/scale t,m*(scale t*cos (w*t)-sin (w*t)/w))

theorem pulse_deriv {w t : ℝ} (hw : 0 < w) (m : ℝ) (hs : 0 < scale t) :
    HasDerivAt (pulse w m)
      (reciprocal scale t * (pulse w m t).2,-(scale t^2*w^2)*(pulse w m t).1) t := by
  have da : HasDerivAt scale 1 t := (hasDerivAt_id' t).const_add 1
  have dx := (hasDerivAt_id' t).const_mul w
  have ds := dx.sin.div_const w
  have dq := (ds.const_mul m).div da hs.ne'
  have dp := ((da.mul dx.cos).sub ds).const_mul m
  convert dq.prodMk dp using 1
  ext <;> simp only [pulse,reciprocal] <;>
    field_simp
  ring

variable {I : Type*} {e : I → ℝ}

theorem pulse_mode {w : ℝ} (hw : 0 < w) (m : ℝ) (i : I) (he : e i = w^2) :
    Mode (reciprocal scale) (stiffness scale e 0 i) 0 last (pulse w m) := by
  intro t ht
  dsimp only
  rw [field_at,stiffness,he,Pi.zero_apply,Pi.zero_apply,add_zero]
  exact (pulse_deriv hw m (scale_pos t ht)).hasDerivWithinAt

theorem beginning (w m : ℝ) : pulse w m 0 = (0,m) := by simp [pulse,scale]

theorem endpoint (n : ℕ) (m : ℝ) : pulse n m last = (0,ratio*m) := by
  have s : sin ((n:ℝ)*last) = 0 := by
    simpa only [zero_add,sin_zero,last] using sin_add_nat_mul_two_pi 0 n
  have c : cos ((n:ℝ)*last) = 1 := cos_nat_mul_two_pi n
  simp [pulse,s,c,ratio]
  exact mul_comm _ _

abbrev Modes (e : I → ℝ) := ∀ i, Frame (reciprocal scale) (stiffness scale e 0 i) 0 last

theorem regular (e : I → ℝ) : Nonempty (Modes e) := by
  obtain ⟨cr,ck⟩ := regular_coefficients e (a := scale) (V := 0) (by unfold scale; fun_prop)
    scale_pos (fun _ => continuousOn_const)
  exact from_coefficients cr ck last_pos.le

theorem squeeze (F : Modes e) (i : I) {n : ℕ} (hn : 0 < n) (he : e i = (n:ℝ)^2) (m : ℝ) :
    push (F i) last (0,m) = (0,ratio*m) := by
  have u := determined (F i) _ (pulse_mode (Nat.cast_pos.mpr hn) m i he)
    (right_mem_Icc.mpr last_pos.le)
  rw [beginning,endpoint] at u
  exact u.symm

end Unified.Radiation
