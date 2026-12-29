import StrokeWork

/-!
# Measuring the standard with quantum scores

A pure real Bloch vector realizes each tested needle. Two signed
projections are measured using the same positive reference score.
The ratio identifies the calibration without a total-energy sample.
Endpoint additions to a fixed-end first-variation assay have no effect.
We also bracket the calibration from imprecise projection data.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Force
open Real

/-- A force assay varies the interior of a trial. Endpoint configurations
may depend on the load and on the mode, but are fixed during the variation. -/
structure Assay (Y : Type*) where
  action : ℝ → ℝ → Bool → ℝ → ℝ
  start : ℝ → ℝ → Bool → Y
  finish : ℝ → ℝ → Bool → Y

namespace Assay
variable {Y : Type*} (U : Assay Y)

def needle : Needle :=
  ⟨fun x s => deriv (U.action x s false) 0,fun x s => deriv (U.action x s true) 0⟩

def addEnd (F : Y → ℝ) : Assay Y :=
  { U with action := fun x s j r =>
    U.action x s j r + F (U.finish x s j) - F (U.start x s j) }

theorem unchanged (F : Y → ℝ) : (U.addEnd F).needle = U.needle := by
  simp only [needle,addEnd,deriv_sub_const,deriv_add_const]

theorem work (F : Y → ℝ) (P : Stroke) :
    P.work (U.addEnd F).needle = P.work U.needle := by rw [U.unchanged]

theorem measured (F : Y → ℝ) (m v : ℝ) (p : U.needle.Test) (a : 0 ≤ v) :
    ∃! w, (U.addEnd F).needle.identifiesWork m v w := by
  rw [U.unchanged]
  exact Needle.unique p m a

end Assay

namespace Qubit
open Pauli Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder Circuit

def spin (v : Tri) : selfAdjoint Q := ⟨op 0 v,hermitian _ _⟩
def z := spin (0,0,1)
def x := spin (1,0,0)
def state (D : Needle) (a b : ℝ) : Tri := (D.Y a b,0,D.X a b)

variable {D : Needle} (p : D.Test) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)

include p ha hb

theorem pure : norm2 (state D a b) = 1 := by
  simp [norm2,state,inner3]
  linarith only [p.unit a b ha hb]

def probe (p : D.Test) (ha : 0 ≤ a) (hb : 0 ≤ b) : State Q :=
  prepare _ (pure p ha hb).le

theorem axes : ave (probe p ha hb) z = D.X a b ∧ ave (probe p ha hb) x = D.Y a b := by
  have u (v : Tri) : ave (probe p ha hb) (spin v) = inner3 v (state D a b) := by
    change (prepare _ (pure p ha hb).le).ev (op 0 v) = _
    rw [expectation _ _ ⟨_,_⟩]
    simp [Meter.mean]
  rw [z,x,u,u]
  simp [inner3,state]

variable (B : Bench Q) {E : Type*} [AddCommGroup E] [Module ℝ E]
    (P : Experiment E) {i : ℝ} (h : 0 < i) (k : i = P.I)
include h k

theorem observed :
    B.mean (probe p ha hb) P i z = D.X a b ∧ B.mean (probe p ha hb) P i x = D.Y a b := by
  rw [B.first _ _ h k,B.first _ _ h k]
  exact axes p ha hb

omit ha hb in
theorem calibrates :
    let u := probe p zero_le_one zero_le_one
    B.mean u P i z / B.mean u P i x - 1 = D.bias := by
  have e := observed p zero_le_one zero_le_one B P h k
  dsimp only
  rw [e.1,e.2]
  rfl

end Qubit

/-- Error bars belong to the two projections at the unit setting. -/
structure Trial where
  x : ℝ
  y : ℝ
  ε : ℝ
  visible : ε < y

namespace Trial
variable (U : Trial)

def covers (D : Needle) :=
  |D.X 1 1-U.x| ≤ U.ε ∧ |D.Y 1 1-U.y| ≤ U.ε

def lo := max 0 ((U.x-U.ε)/(U.y+U.ε)-1)
def hi := (U.x+U.ε)/(U.y-U.ε)-1

theorem certified {D : Needle} (p : D.Test) (h : U.covers D) :
    U.lo ≤ D.bias ∧ D.bias ≤ U.hi := by
  obtain ⟨a,b⟩ := abs_le.mp h.1
  obtain ⟨c,d⟩ := abs_le.mp h.2
  have y := p.tilt 1 zero_le_one
  have x := p.responds 1 zero_lt_one
  have l : 0 < U.y+U.ε := by linarith only [d,y]
  have u := sub_pos.mpr U.visible
  unfold lo hi
  rw [max_le_iff]
  refine ⟨⟨Needle.nonnegative p,?_⟩,?_⟩ <;> rw [Needle.bias,Needle.ratio,sub_le_sub_iff_right]
  · apply le_trans ((div_le_div_of_nonneg_right
      (show U.x-U.ε ≤ D.X 1 1 by linarith only [a]) l.le))
    exact div_le_div_of_nonneg_left x.le y (by linarith only [d])
  · exact (div_le_div_of_nonneg_left x.le u (show U.y-U.ε ≤ D.Y 1 1 by
      linarith only [c])).trans (div_le_div_of_nonneg_right (by linarith only [b]) u.le)

theorem exact (D : Needle) (p : D.Test) :
    let R : Trial := ⟨D.X 1 1,D.Y 1 1,0,p.tilt 1 zero_le_one⟩
    R.covers D ∧ R.lo = D.bias ∧ R.hi = D.bias := by
  simp only [covers,lo,hi,sub_zero,add_zero,sub_self,abs_zero,le_refl,true_and]
  exact ⟨max_eq_right (Needle.nonnegative p),rfl⟩

end Trial

theorem range {k l v : ℝ} (a : 0 ≤ k) (h : k ≤ l) (e : 0 ≤ v) (m : ℝ) :
    0 ≤ Intrinsic.response k m v - Intrinsic.response l m v ∧
    Intrinsic.response k m v - Intrinsic.response l m v ≤ l-k := by
  have p : Intrinsic.response l m v ≤ Intrinsic.response k m v := by
    rcases h.eq_or_lt with d|d
    · rw [d]
    rcases e.eq_or_lt with r|r
    · rw [← r,Intrinsic.isotropic _ (a.trans h),Intrinsic.isotropic _ a]
    exact (Intrinsic.drift a d r m).le
  refine ⟨sub_nonneg.mpr p,?_⟩
  have u : √((k+|m|)^2+v) ≤ √((l+|m|)^2+v) :=
    sqrt_le_sqrt (by gcongr)
  unfold Intrinsic.response
  linarith only [u]

theorem forecast {D : Needle} (p : D.Test) {T : Trial} (h : T.covers D)
    {m v w : ℝ} (hv : 0 ≤ v) (e : D.identifiesWork m v w) :
    Intrinsic.response T.hi m v ≤ w ∧ w ≤ Intrinsic.response T.lo m v ∧
    Intrinsic.response T.lo m v - Intrinsic.response T.hi m v ≤ T.hi - T.lo := by
  have a := T.certified p h
  have b : 0 ≤ T.lo := le_max_left ..
  rw [(Needle.absolute p m hv).mp e]
  exact ⟨sub_nonneg.mp (range (Needle.nonnegative p) a.2 hv m).1,
    sub_nonneg.mp (range b a.1 hv m).1,(range b (a.1.trans a.2) hv m).2⟩

end Force
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Force.Assay.unchanged
#print axioms SymmetryOrder.Controller.Force.Assay.work
#print axioms SymmetryOrder.Controller.Force.Assay.measured
#print axioms SymmetryOrder.Controller.Force.Qubit.pure
#print axioms SymmetryOrder.Controller.Force.Qubit.axes
#print axioms SymmetryOrder.Controller.Force.Qubit.observed
#print axioms SymmetryOrder.Controller.Force.Qubit.calibrates
#print axioms SymmetryOrder.Controller.Force.Trial.certified
#print axioms SymmetryOrder.Controller.Force.Trial.exact
#print axioms SymmetryOrder.Controller.Force.range
#print axioms SymmetryOrder.Controller.Force.forecast
