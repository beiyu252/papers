import SymmetryOrder.Directional.MovingPair
import SymmetryOrder.Directional.ScalarRecord
import SymmetryOrder.Directional.ScalarBias

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Taub

open Berger Matter.Standing
open Berger.Trace (Samples record Q Q₁ Q₂ Q₃)

variable {J : Set ℝ} {M : Ensemble Bool J} {r : ℝ}

/-!
# Temporal data at the synchronized pair

Both measured traces have equal value and first two derivatives.
The third derivative distinguishes the two signed shears.
-/

def twice (q : ℝ → ℝ) :=
  (q 0,deriv q 0,deriv (deriv q) 0)

def early (T z : ℝ) :=
  (T^2+4/5*z^2,Trace.first T (z^2),Trace.second T (z^2) 1)

def late (T z : ℝ) :=
  Trace.bias T (z^2) 1+128*z^3

theorem profiles (match_ : matched M r) (s : J) (x : Bool) :
    let q := record M left right s x
    let u := label r x
    twice q = early (theta u) (shear u) ∧ deriv (deriv (deriv q)) 0 = late (theta u) (shear u) := by
  let v := M.orbit x
  let q := record M left right s x
  let u := label r x
  obtain ⟨sol,e⟩ := Trace.on_window M left right s x distinct
    match_.1 match_.2.2.1 match_.2.2.2.1 ⟨0,match_.2.1⟩
  have j : Samples q 0 (Q v 0) (Q₁ v 0) (Q₂ v 0) (Q₃ v 0) := Trace.reads sol e
  have snap : v.snapshot 0 = (1,1,u,transverse u) := match_.2.2.2.2 x
  simp only [Orbit.snapshot,Prod.mk.injEq] at snap
  have xy := (Trace.round sol.self_of_nhds (snap.1.trans snap.2.1.symm)).2.1
  have xx : Trace.X v 0 = 1 := by norm_num [Trace.X,snap.1]
  have tt : Trace.h v 0 = theta u := by rw [Trace.h,snap.2.2.1,snap.2.2.2];rfl
  have zz : Trace.z v 0 = shear u := by rw [Trace.z,snap.2.2.1,snap.2.2.2];rfl
  obtain ⟨a,b,c⟩ := Trace.coefficients (v := v) (s := 0) xy
  change twice q = early (theta u) (shear u) ∧ deriv (deriv (deriv q)) 0 = late (theta u) (shear u)
  rw [twice,j.base,j.one.deriv,j.two.deriv,j.three.deriv,a,b,c,Q,tt,Trace.w,zz,xx]
  refine ⟨rfl,?_⟩
  unfold late
  ring

theorem third_gap (match_ : matched M r) (hr : r ≠ 0) (s : J) :
    let f := record M left right s false
    let g := record M left right s true
    twice f = twice g ∧ deriv (deriv (deriv f)) 0 - deriv (deriv (deriv g)) 0 = 256*shear r^3 ∧
    deriv (deriv (deriv f)) 0 ≠ deriv (deriv (deriv g)) 0 := by
  obtain ⟨l,d⟩ := profiles match_ s false
  obtain ⟨u,e⟩ := profiles match_ s true
  simp only [label,if_false,if_true,Bool.false_eq_true] at l d u e
  dsimp only
  rw [l,d,u,e,(pair hr).1,(pair hr).2,early,early,late,late,neg_sq]
  have nz : shear r ≠ 0 := by
    rw [(normal hr).2]
    intro eq
    have bad : r^2+1 = 0 := by
      field_simp at eq
      linarith
    nlinarith [sq_nonneg r]
  refine ⟨rfl,by ring,?_⟩
  intro eq
  apply pow_ne_zero 3 nz
  linarith

end SymmetryOrder.Directional.Taub
