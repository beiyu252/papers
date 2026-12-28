import SymmetryOrder.Reaction.Torque

noncomputable section

open Real Set Topology Filter
open scoped ContDiff

namespace SymmetryOrder.Reaction.Release

open Intrinsic.Delay

/-!
# A shared complete past includes the qubit, its phase and its derivatives
-/

def jets (b t : ℝ) (n : ℕ) :=
  (iteratedDeriv n (angle b) t,iteratedDeriv n (fun u => (spin b u).1) t,
    iteratedDeriv n (fun u => (spin b u).2.1) t,iteratedDeriv n (fun _ : ℝ => (1:ℝ)/2) t)

theorem last_component (b : ℝ) : (fun u => (spin b u).2.2) = (fun _ => (1:ℝ)/2) := rfl

abbrev Full (s : ℝ) := Record s × (Iic s → ℕ → ℝ × ℝ × ℝ × ℝ)
def read (b s : ℝ) : Full s := (past b s,fun t => jets b t)

variable {b c s : ℝ} (hb : 0 ≤ b) (h : b < c)

include hb h in
theorem common {t : ℝ} (ht : t ≤ b) : angle b t = angle c t := by
  have k : EqOn (omega b) (omega c) (uIcc 0 t) := by
    intro u hu
    have p : u ≤ b := le_trans hu.2 (sup_le hb ht)
    rw [omega,omega,prior hb p,prior (hb.trans h.le) (p.trans h.le),wait p,
      wait (p.trans h.le)]
  exact intervalIntegral.integral_congr k

theorem first (b : ℝ) : ContDiff ℝ ∞ (fun t => (spin b t).1) :=
  contDiff_const.mul (phase_smooth b).cos

theorem second (b : ℝ) : ContDiff ℝ ∞ (fun t => (spin b t).2.1) :=
  contDiff_const.mul (phase_smooth b).sin

include hb h in
theorem equal (hs : s ≤ b) : read b s = read c s := by
  have u : EqOn (angle b) (angle c) (Iio b) :=
    fun _ ht => common hb h (mem_Iio.mp ht).le
  have z : EqOn (spin b) (spin c) (Iio b) :=
    fun _ ht => congrArg (circle (√3/2) (1/2)) (u ht)
  refine Prod.ext (same hb h hs) ?_
  funext t n
  have k : (t:ℝ) ∈ Iic b := (mem_Iic.mp t.property).trans hs
  have v : EqOn (fun s => (spin b s).1) (fun s => (spin c s).1) (Iio b) :=
    fun _ ht => congrArg Prod.fst (z ht)
  have w : EqOn (fun s => (spin b s).2.1) (fun s => (spin c s).2.1) (Iio b) :=
    fun _ ht => congrArg (fun r : Tri => r.2.1) (z ht)
  change jets b t n = jets c t n
  rw [jets,jets,all_jets (phase_smooth b) (phase_smooth c) u n k,
    all_jets (first b) (first c) v n k,all_jets (second b) (second c) w n k]

include h in
theorem distinct : read b c ≠ read c c :=
  fun w => later h (congrArg Prod.fst w)

include hb h in
theorem hidden (hs : s ≤ b) :
    ¬ ∃ predict : Full s → ℝ, ∀ k ∈ ({b,c} : Set ℝ),
      predict (read k s) = 3*rate k c^2 := by
  rintro ⟨f,g⟩
  have v := g b (by simp)
  rw [equal hb h hs,g c (by simp)] at v
  exact (geometry h).ne v

end SymmetryOrder.Reaction.Release
