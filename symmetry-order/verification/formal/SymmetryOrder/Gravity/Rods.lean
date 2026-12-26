import SymmetryOrder.Prediction.Calibration
import Mathlib.Analysis.Calculus.Deriv.Basic

noncomputable section

open Filter
open scoped Topology

namespace SymmetryOrder.Radial.Rods

open Prediction Prediction.Analyzer

/-!
# Two settings determine a material ruler

R and X are lengths in the reference configuration. X multiplies a
dimensionless radial coordinate. L is an arbitrary positive unit of
length. The two gains may be measured after independent reversible
changes of their outcome labels. No energy enters the preparation.
-/

structure Record where
  first : Trial Score
  second : Trial Score

def prepare (L R X : ℝ) : Record :=
  ⟨meter (R/L) (X/L),meter (R/L) (2*X/L)⟩

namespace Record

def equivalent (P Q : Record) :=
  P.first.comparable Q.first ∧ P.second.comparable Q.second

def readings (P : Record) := (info P.first,info P.second)
def radius (P : Record) (L : ℝ) := L * (2*decode P.readings.1 - decode P.readings.2)
def radial (P : Record) (L : ℝ) := L * (decode P.readings.2 - decode P.readings.1)

variable {P Q : Record} {L R X : ℝ}

theorem self (P : Record) : P.equivalent P :=
  ⟨Trial.identical _,Trial.identical _⟩

theorem transport (h : P.equivalent Q) : P.readings = Q.readings :=
  Prod.ext (Trial.match_sum h.1 fixed fixed) (Trial.match_sum h.2 fixed fixed)

theorem recover (hl : 0 < L) (hr : 0 ≤ R) (hx : 0 ≤ X)
    (h : (prepare L R X).equivalent P) : P.radius L = R ∧ P.radial L = X := by
  have e₁ := (calibration (div_nonneg hr hl.le) (div_nonneg hx hl.le)).2.2
  have e₂ := (calibration (div_nonneg hr hl.le)
    (div_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) hx) hl.le)).2.2
  rw [radius,radial,← transport h]
  dsimp only [readings,prepare]
  rw [e₁,e₂]
  constructor <;> field_simp <;> ring

theorem complete (hl : 0 < L) {S Y : ℝ}
    (hr : 0 ≤ R) (hx : 0 ≤ X) (hs : 0 ≤ S) (hy : 0 ≤ Y) :
    (prepare L R X).readings = (prepare L S Y).readings ↔ R = S ∧ X = Y := by
  obtain ⟨a,b⟩ := recover hl hr hx (self _)
  obtain ⟨c,d⟩ := recover hl hs hy (self _)
  constructor
  · intro h
    unfold radius at a c
    unfold radial at b d
    rw [h] at a b
    exact ⟨a.symm.trans c,b.symm.trans d⟩
  · rintro ⟨rfl,rfl⟩
    rfl

theorem need_two :
    (prepare 1 1 2).readings.1 = (prepare 1 2 1).readings.1 ∧
    (prepare 1 1 2).readings ≠ (prepare 1 2 1).readings := by
  constructor
  · dsimp only [readings,prepare]
    rw [(channels (by norm_num : (0:ℝ) ≤ 1/1) (by norm_num : (0:ℝ) ≤ 2/1)).2.2,
      (channels (by norm_num : (0:ℝ) ≤ 2/1) (by norm_num : (0:ℝ) ≤ 1/1)).2.2]
    norm_num
  · rw [Ne,complete (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
    norm_num

end Record

variable {L x : ℝ} {R X : ℝ → ℝ} {P : ℝ → Record}

def carried (L : ℝ) (R X : ℝ → ℝ) (P : ℝ → Record) (x : ℝ) : Prop :=
  ∀ᶠ y in 𝓝 x, 0 ≤ R y ∧ 0 ≤ X y ∧ (prepare L (R y) (X y)).equivalent (P y)

theorem reconstruct (hl : 0 < L) (h : carried L R X P x) :
    (P x).radius L = R x ∧ (P x).radial L = X x ∧
    deriv (fun y => (P y).radius L) x = deriv R x := by
  have e : ∀ᶠ y in 𝓝 x, (P y).radius L = R y ∧ (P y).radial L = X y := by
    filter_upwards [h] with y hy
    exact Record.recover hl hy.1 hy.2.1 hy.2.2
  have e' : (fun y => (P y).radius L) =ᶠ[𝓝 x] R := e.mono fun _ hy => hy.1
  exact ⟨e.self_of_nhds.1,e.self_of_nhds.2,e'.deriv_eq⟩

end SymmetryOrder.Radial.Rods
