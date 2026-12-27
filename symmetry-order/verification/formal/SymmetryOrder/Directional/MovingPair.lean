import SymmetryOrder.Directional.Synchronized
import SymmetryOrder.Directional.VacuumDrift
import SymmetryOrder.Directional.StaticUniverse

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Directional.Taub

open Berger Matter.Standing

/-!
# Two moving vacuum histories measured on the same clock

Use the fixed point preparations at false and true. Each
history is probed separately with the common conserved contrast.
No detector input is a total or a prior state-identification law.
-/

variable {J : Set ℝ} {M : Ensemble Bool J} {r G : ℝ}

def reported (M : Ensemble Bool J) (s : J) (G : ℝ) (x : Bool) (t : J) :=
  (M.totalRead left right s 0 0 G x t).toReal

theorem at_origin (h : matched M r) (hg : 0 < G) (s : J) (x : Bool) :
    reported M s G x ⟨0,h.2.1⟩ = E G (label r x) := by
  let v := M.orbit x
  have eq : v.snapshot 0 = (1,1,label r x,transverse (label r x)) := h.2.2.2.2 x
  simp only [Orbit.snapshot,Prod.mk.injEq] at eq
  refine (M.decodes left right s 0 0 G x distinct hg ⟨0,h.2.1⟩).2.trans ?_
  change Hopf.energy G (v.a 0) (v.b 0) (v.U 0) (v.V 0) = _
  rw [eq.1,eq.2.1,eq.2.2.1,eq.2.2.2]
  rfl

def trial (M : Ensemble Bool J) (z : J) (G r : ℝ) : Prop :=
  let P := M.view.instrument left right
  (∀ t : J, ∀ H c, Axes.S (P t) H c + Axes.O (P t) H c = 1/2) ∧
  (∀ R, Axes.S (P z) (K r R) 0 = Axes.S (P z) (K (-1/r) R) 0 ∧
        Axes.O (P z) (K r R) 0 = Axes.O (P z) (K (-1/r) R) 0) ∧
  (∀ s : J, let T := reported M s G
    0 < T true z ∧ T false z = r^2 * T true z ∧
    ∀ x (t : J), ∀ ε : ℝ, 0 < ε → ∃ u : J, |(u:ℝ)-t| < ε ∧ T x u ≠ T x t)

theorem two_histories (hr : r ≠ 0) (hg : 0 < G) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r), trial M ⟨0,h.2.1⟩ G r := by
  obtain ⟨J,M,h⟩ := synchronized hr
  refine ⟨J,M,h,fun t H c => (M.view.history left right t H c).trans control,
    fun R => (equal hr _ R).2.2,?_⟩
  intro s
  have l := at_origin h hg s false
  have u := at_origin h hg s true
  have hv : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  refine ⟨(energy_pos hv hg).trans_eq u.symm,
    l.trans ((ratio hr G).trans (congrArg (fun e => r^2 * e) u.symm)),?_⟩
  intro x t ε he
  exact (M.drift left right s 0 0 G x distinct hg h.2.2.1 h.1 t he).2.2

end SymmetryOrder.Directional.Taub
