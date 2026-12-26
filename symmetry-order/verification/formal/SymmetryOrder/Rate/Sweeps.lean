import SymmetryOrder.Rate.Collar
import SymmetryOrder.Rate.Variation

noncomputable section

open MeasureTheory Set
open scoped ENNReal

namespace SymmetryOrder.Rate

/-!
# Static and evolving systems exhausted by marked screens

The index can be unbounded. A sweep is part of the experiment.
Reversing or monotonically relabelling a sweep preserves the result.
A degenerate centre is assigned the regular limiting value zero.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : ℝ → Experiment D} {z : ℝ}
    {ι : Type*} [LinearOrder ι]

def massAt (G : ℝ) (Q : Experiment B) (z : ℝ) (U : ℝ → Experiment D)
    (C : ι → Option (Survey X V)) (t : ℝ) (i : ι) : ℝ :=
  match C i with
  | none => 0
  | some s => (s.cut t).measure G Q z (U t)

def calibratedAt (F : ι → ℝ → ℝ → ℝ → ℝ)
    (C : ι → Option (Survey X V)) (t : ℝ) (i : ι) : ℝ :=
  match C i with
  | none => 0
  | some s => (s.cut t).physical (F i t)

def budget (G : ℝ) (Q : Experiment B) (z : ℝ) (U : ℝ → Experiment D)
    (C : ι → Option (Survey X V)) (S : Set ι) (t : ℝ) :=
  total (massAt G Q z U C t) S

variable (G : ℝ) (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z)
    (C : ι → Option (Survey X V)) (S : Set ι)
    (F : ι → ℝ → ℝ → ℝ → ℝ)
    (h : ∀ i s, C i = some s → ∀ t, Standard G (s.cut t).R (F i t))

include L hp

omit [LinearOrder ι] in
include h in
theorem identify (t : ℝ) : massAt G Q z U C t = calibratedAt F C t := by
  funext i
  unfold massAt calibratedAt
  cases e : C i with
  | none => rfl
  | some s => exact ((s.cut t).both (L t) hp (h i s e t)).1

omit [LinearOrder ι] in
theorem rigid (f : ∀ i s, C i = some s → s.collar.fixed) (t r : ℝ) :
    massAt G Q z U C t = massAt G Q z U C r := by
  funext i
  unfold massAt
  cases e : C i with
  | none => rfl
  | some s => exact s.static G L hp (f i s e) t r

include h in
theorem from_information (f : ∀ i s, C i = some s → s.collar.fixed) (t r : ℝ) :
    budget G Q z U C S t = total (calibratedAt F C t) S ∧
    budget G Q z U C S r = total (calibratedAt F C r) S ∧
    budget G Q z U C S t = budget G Q z U C S r ∧
    total (calibratedAt F C t) S = total (calibratedAt F C r) S := by
  unfold budget
  rw [← identify G L hp C F h t,← identify G L hp C F h r,rigid G L hp C f t r]
  exact ⟨rfl,rfl,rfl,rfl⟩

/-- A cut-by-cut kinematic residual, including the change of shape. -/
def correction (G : ℝ) (C : ι → Option (Survey X V)) (t r : ℝ) (i : ι) : ℝ :=
  match C i with
  | none => 0
  | some s =>
    let T := s.cut t
    let R := s.cut r
    (T.R/R.R-1) * s.collar.read G r + T.R/(32*Real.pi*G)*(T.moment-R.moment)

omit [LinearOrder ι] in
theorem deform (t r : ℝ) : (fun i => massAt G Q z U C t i - massAt G Q z U C r i) =
    correction G C t r := by
  funext i
  unfold massAt correction
  cases C i with
  | none => exact sub_zero _
  | some s =>
    dsimp only
    rw [← s.measured G L hp r]
    linarith [Cut.growth (s.cut t) (s.cut r) G (L t) (L r) hp]

include h in
theorem whole_change (t r : ℝ) :
    let E := fun w => total (calibratedAt F C w) S
    let d := total (correction G C t r) S
    E t ≤ E r + d ∧ E r ≤ E t + d := by
  have hc := change (massAt G Q z U C t) (massAt G Q z U C r) S
  dsimp only at hc ⊢
  rwa [deform G L hp C t r,identify G L hp C F h t,identify G L hp C F h r] at hc

end SymmetryOrder.Rate
