import SymmetryOrder.Directional.Ramp
import SymmetryOrder.Directional.Locality

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# A signal arriving from unbounded order

All inputs vanish. The differential equations are linear, continuous
in time, and have just one neighbour per row. The coefficient in row
n never exceeds w n. A zero solution and a nonzero solution share
all initial data.
-/

variable {w : ℕ → ℝ}

def time (w : ℕ → ℝ) (n : ℕ) :=
  8 * ((∑' k, step w k) - ∑ k ∈ Finset.range n, step w k)

def clock (w : ℕ → ℝ) (n : ℕ) (t : ℝ) := (t - time w (n+1)) * (w n / 2)
def wave (w : ℕ → ℝ) (n : ℕ) (_ : Unit) (t : ℝ) := pulse (clock w n t)
def drive (w : ℕ → ℝ) (n : ℕ) (t : ℝ) := slope (clock w n t) * (w n / 2)

theorem transit (w : ℕ → ℝ) (n : ℕ) : time w n - time w (n+1) = 8*step w n := by
  rw [time,time,Finset.sum_range_succ]
  ring

theorem nonneg_time (r : Rates w) (a : Summable (step w)) (n : ℕ) :
    0 ≤ time w n := by
  have h := a.sum_le_tsum (Finset.range n) (fun i _ => (step_pos r i).le)
  exact mul_nonneg (by norm_num) (sub_nonneg.2 h)

theorem ready (r : Rates w) (n : ℕ) {t : ℝ} (h : time w n ≤ t) :
    wave w n () t = 1 := by
  apply (after _).1
  unfold clock
  have hp := r.pos n
  apply le_trans _ (mul_le_mul_of_nonneg_right
    (show time w n - time w (n+1) ≤ t - time w (n+1) by linarith) (show 0 ≤ w n / 2 by positivity))
  rw [transit,step]
  field_simp
  norm_num

theorem off (r : Rates w) (a : Summable (step w)) : Silent (wave w) 0 := by
  intro n i
  have h := nonneg_time r a (n+1)
  have he : clock w n 0 ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) (half_pos (r.pos _)).le
  exact (before he).1

theorem drive_bound (r : Rates w) (n : ℕ) (t : ℝ) :
    0 ≤ drive w n t ∧ drive w n t ≤ w n := by
  obtain ⟨_,_,h₁,h₂⟩ := limits (clock w n t)
  exact ⟨mul_nonneg h₁ (half_pos (r.pos n)).le,
    (mul_le_mul_of_nonneg_right h₂ (half_pos (r.pos n)).le).trans (by linarith)⟩

theorem law (r : Rates w) (n : ℕ) (t : ℝ) :
    HasDerivAt (wave w n ()) (drive w n t * wave w (n+1) () t) t := by
  have h : HasDerivAt (clock w n) (w n/2) t := by
    simpa only [one_mul,clock] using
      (((hasDerivAt_id' t).sub_const (time w (n+1))).mul_const (w n/2))
  have a : HasDerivAt (wave w n ()) (drive w n t) t :=
    (smooth_pulse (clock w n t)).comp t h
  rcases le_total (time w (n+1)) t with b | b
  · rwa [ready r _ b,mul_one]
  have he : clock w n t ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 b) (half_pos (r.pos _)).le
  have hd : drive w n t = 0 := by rw [drive,(before he).2,zero_mul]
  rwa [hd,zero_mul,← hd]

theorem admissible (r : Rates w) (J : Set ℝ) : Dynamics J w (wave w) 0 where
  unit t _ n _ := by
    obtain ⟨h,h',_⟩ := limits (clock w n t)
    rw [wave,abs_of_nonneg h]
    exact h'
  smooth t _ n _ := (law r n t).differentiableAt
  test t _ n i M _ h := by
    cases i
    rw [(law r n t).deriv]
    change |_ - 0| ≤ _
    rw [sub_zero,abs_mul,abs_of_nonneg (drive_bound r n t).1]
    exact mul_le_mul (drive_bound r n t).2 (h ()) (abs_nonneg _) (r.pos _).le

def Resolves (w : ℕ → ℝ) : Prop :=
  ∀ (d : ℕ → Unit → ℝ → ℝ) (s t : ℝ), Dynamics [[s,t]] w d 0 → Silent d s → Silent d t

theorem sharp (r : Rates w) : Resolves w ↔ ¬ Summable (step w) := by
  constructor
  · intro h a
    have hx := h (wave w) 0 (time w 0) (admissible r _) (off r a) 0 ()
    rw [ready r _ le_rfl] at hx
    exact one_ne_zero hx
  · intro h d s t e z
    exact unique r h e (fun _ _ _ _ => rfl) z

end SymmetryOrder.Directional.Response
