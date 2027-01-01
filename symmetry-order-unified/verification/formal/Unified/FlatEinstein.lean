import Unified.DecisionRisk

/-! Flat four-dimensional linearized Einstein complex. Work on the space
of smooth scalar fields, so the four derivatives commute. No invertibility
of the metric perturbation operator or choice of modes is assumed. -/
noncomputable section
namespace Unified.Einstein
open Finset

abbrev Axis := Fin 4
abbrev VectorField (E : Type*) := Axis → E
abbrev TensorField (E : Type*) := Axis → Axis → E

def sign (i : Axis) : ℝ := if i = 0 then -1 else 1

theorem sign_sq (i : Axis) : sign i * sign i = 1 := by
  unfold sign
  split <;> norm_num

variable {E : Type*} [AddCommGroup E] [Module ℝ E]
  (d : Axis → E →ₗ[ℝ] E)

def PartialCommutes (d : Axis → E →ₗ[ℝ] E) : Prop :=
  ∀ i j f, d i (d j f) = d j (d i f)

def box (d : Axis → E →ₗ[ℝ] E) (f : E) : E :=
  ∑ i, sign i • d i (d i f)

def boxOne (d : Axis → E →ₗ[ℝ] E) (w : VectorField E) : VectorField E :=
  fun j => box d (w j)

def boxTwo (d : Axis → E →ₗ[ℝ] E) (h : TensorField E) : TensorField E :=
  fun i j => box d (h i j)

def divergence (d : Axis → E →ₗ[ℝ] E) (w : VectorField E) : E :=
  ∑ i, sign i • d i (w i)

def transverse (d : Axis → E →ₗ[ℝ] E) (h : TensorField E) : VectorField E :=
  fun j => ∑ i, sign i • d i (h i j)

def metricTerm (i j : Axis) (f : E) : E := if i = j then sign i • f else 0

def gauge (d : Axis → E →ₗ[ℝ] E) (w : VectorField E) : TensorField E :=
  fun i j => d i (w j) + d j (w i) - metricTerm i j (divergence d w)

def einstein (d : Axis → E →ₗ[ℝ] E) (h : TensorField E) : TensorField E :=
  boxTwo d h - gauge d (transverse d h)

theorem symmetric_gauge (w : VectorField E) (i j : Axis) : gauge d w i j = gauge d w j i := by
  by_cases h : i = j
  · rw [h]
  · simp [gauge,metricTerm,h,Ne.symm h,add_comm]

theorem symmetric_tensor (h : TensorField E) (sym : ∀ i j, h i j = h j i) (i j : Axis) :
    einstein d h i j = einstein d h j i := by
  simp only [einstein,Pi.sub_apply,boxTwo]
  rw [sym i j,symmetric_gauge d _ i j]

theorem contract_metric (j : Axis) (f : E) :
    ∑ i, sign i • d i (metricTerm i j f) = d j f := by
  rw [Finset.sum_eq_single j]
  · simp [metricTerm,smul_smul,sign_sq]
  · intro i _ hi
    simp [metricTerm,hi]
  · simp

theorem subsidiary_wave (comm : PartialCommutes d) (w : VectorField E) :
    transverse d (gauge d w) = boxOne d w := by
  funext j
  simp only [transverse,gauge,map_add,map_sub,smul_add,smul_sub,sum_sub_distrib,
    sum_add_distrib,contract_metric]
  have e : ∑ i, sign i • d i (d j (w i)) = d j (divergence d w) := by
    rw [divergence,map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul,comm i j]
  rw [e,add_sub_cancel_right]
  rfl

theorem derivative_wave (comm : PartialCommutes d) (j : Axis) (f : E) :
    d j (box d f) = box d (d j f) := by
  unfold box
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul,comm j i,comm j i f]

theorem divergence_wave (comm : PartialCommutes d) (w : VectorField E) :
    divergence d (boxOne d w) = box d (divergence d w) := by
  unfold divergence boxOne
  simp_rw [derivative_wave d comm]
  unfold box
  simp only [map_sum,map_smul,Finset.smul_sum]
  rw [Finset.sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => smul_comm _ _ _

theorem transverse_wave (comm : PartialCommutes d) (h : TensorField E) :
    transverse d (boxTwo d h) = boxOne d (transverse d h) := by
  funext j
  exact divergence_wave d comm (fun i => h i j)

theorem linear_bianchi (comm : PartialCommutes d) (h : TensorField E) :
    transverse d (einstein d h) = 0 := by
  have sub (x y : TensorField E) :
      transverse d (x-y) = transverse d x - transverse d y := by
    funext i
    simp only [transverse,Pi.sub_apply,map_sub,smul_sub,sum_sub_distrib]
  rw [einstein,sub,transverse_wave d comm,subsidiary_wave d comm,sub_self]

theorem fixed_wave (h : TensorField E) :
    einstein d h + gauge d (transverse d h) = boxTwo d h := sub_add_cancel _ _

theorem box_metric (i j : Axis) (f : E) :
    box d (metricTerm i j f) = metricTerm i j (box d f) := by
  by_cases eq : i=j
  · simp only [metricTerm,if_pos eq,box,map_smul,Finset.smul_sum]
    exact sum_congr rfl fun _ _ => smul_comm _ _ _
  · simp [metricTerm,eq,box]

theorem pure_gauge (comm : PartialCommutes d) (w : VectorField E) :
    einstein d (gauge d w) = 0 := by
  rw [einstein,subsidiary_wave d comm,sub_eq_zero]
  funext i j
  have add (x y z : E) : box d (x+y-z) = box d x + box d y - box d z := by
    simp only [box,map_sub,map_add,smul_sub,smul_add,sum_sub_distrib,sum_add_distrib]
  simp only [boxTwo,gauge,add,box_metric,divergence_wave d comm,boxOne,derivative_wave d comm]

end Unified.Einstein
