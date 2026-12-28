import SymmetryOrder.Intrinsic.Release

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Delay

/-!
# Equality of the complete past, including directional rates

The scale, normal expansion, scalar field and scalar velocity are
retained at all past times with every derivative order.
-/

def data (b t : ℝ) (n : ℕ) :=
  (iteratedDeriv n (scale b) t,iteratedDeriv n (rate b) t,
    iteratedDeriv n (field b) t,iteratedDeriv n (speed b) t)

abbrev Record (s : ℝ) := Iic s → ℕ → ℝ × ℝ × ℝ × ℝ

def past (b s : ℝ) : Record s := fun t => data b t

variable {b c s : ℝ}

theorem wait (h : s ≤ b) : field b s = 0 :=
  expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr h)

theorem start (h : b < s) : 0 < field b s :=
  expNegInvGlue.pos_of_pos (sub_pos.mpr h)

theorem stopped (h : s ≤ b) : rate b s = -6 ∧ speed b s = 0 := by
  simp [rate,speed,wait h,H,L]

theorem prior (p : 0 ≤ b) (h : s ≤ b) : scale b s = exp (-6*s) := by
  have e : EqOn (rate b) (fun _ => -6) (uIcc 0 s) :=
    fun _ hx => (stopped (le_trans hx.2 (sup_le p h))).1
  rw [scale,logs,intervalIntegral.integral_congr e,intervalIntegral.integral_const]
  simp only [sub_zero,smul_eq_mul,mul_comm s]

theorem same (p : 0 ≤ b) (h : b < c) (hs : s ≤ b) : past b s = past c s := by
  have u : EqOn (field b) (field c) (Iio b) :=
    fun _ hx => (wait (mem_Iio.mp hx).le).trans (wait ((mem_Iio.mp hx).trans h).le).symm
  have v : EqOn (rate b) (rate c) (Iio b) :=
    fun _ hx => (stopped (mem_Iio.mp hx).le).1.trans (stopped ((mem_Iio.mp hx).trans h).le).1.symm
  have w : EqOn (speed b) (speed c) (Iio b) :=
    fun _ hx => (stopped (mem_Iio.mp hx).le).2.trans (stopped ((mem_Iio.mp hx).trans h).le).2.symm
  have a : EqOn (scale b) (scale c) (Iio b) :=
    fun _ hx => (prior p (mem_Iio.mp hx).le).trans (prior (p.trans h.le) ((mem_Iio.mp hx).trans h).le).symm
  funext t n
  have k : (t:ℝ) ∈ Iic b := (mem_Iic.mp t.property).trans hs
  change data b t n = data c t n
  have y : ∀ j, EqOn (iteratedDeriv j (speed b)) (iteratedDeriv j (speed c)) (Iic b) :=
    all_jets (regular_L b 2) (regular_L c 2) w
  rw [data,data,all_jets (regular_field b) (regular_field c) u n k,
    all_jets (regular_rate b) (regular_rate c) v n k,
    all_jets (regular_scale b) (regular_scale c) a n k,
    y n k]

theorem later (h : b < c) : past b c ≠ past c c := by
  intro v
  have e := congrArg (fun g : Record c => (g ⟨c,mem_Iic.mpr le_rfl⟩ 0).2.2.1) v
  simp only [past,data,iteratedDeriv_zero] at e
  exact (start h).ne' (e.trans (wait le_rfl))

end SymmetryOrder.Intrinsic.Delay
