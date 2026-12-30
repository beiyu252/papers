import Unified.OneInput
import Unified.ExactExamples
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

/-! Local independence of the entropy deficit and the prediction gain
on the open three-point probability simplex. -/
noncomputable section
namespace Unified.Chart
open Filter Topology
open scoped ContDiff

abbrev Plane := ℝ × ℝ
def center : Plane := (4/7, 2/7)
def last (v : Plane) : ℝ := 1 - v.1 - v.2
def law (v : Plane) : Fin 3 → ℝ := ![v.1, v.2, last v]
def read (v : Plane) : Plane := (bits (law v), gain (law v) (1/2))

def rowX : ℝ := 98 * (1/100 - 1/361)
def rowY : ℝ := 98 * (1/100 - 1/169)

theorem nonsingular : 0 < 2*rowY - rowX := by norm_num [rowX,rowY]

def jac : Plane ≃L[ℝ] Plane where
  toFun x := (2*x.1+x.2, rowX*x.1+rowY*x.2)
  invFun v := ((rowY*v.1-v.2)/(2*rowY-rowX), (2*v.2-rowX*v.1)/(2*rowY-rowX))
  map_add' x y := by ext <;> simp <;> ring
  map_smul' c x := by ext <;> simp <;> ring
  left_inv x := by
    ext <;> norm_num [rowX,rowY] <;> ring
  right_inv x := by
    ext <;> norm_num [rowX,rowY] <;> ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem direct (v : Plane) :
    read v =
      ((Real.log 3 + (v.1*Real.log v.1 + v.2*Real.log v.2 + last v*Real.log (last v))) / Real.log 2,
        atom (1/3) (1/2) v.1 + atom (1/3) (1/2) v.2 + atom (1/3) (1/2) (last v)) := by
  unfold read bits gain weight
  rw [Fin.sum_univ_three,Fin.sum_univ_three, Fintype.card_fin]
  norm_num only [Nat.cast_ofNat, one_div]
  rfl

theorem regular : ContDiffAt ℝ ω read center := by
  rw [funext direct]
  have x : center.1 ≠ 0 := by norm_num [center]
  have y : center.2 ≠ 0 := by norm_num [center]
  have z : last center ≠ 0 := by norm_num [last,center]
  unfold atom
  unfold last at *
  fun_prop (disch := norm_num [center])

theorem log_ratios :
    Real.log center.1 - Real.log (last center) = 2*Real.log 2 ∧
    Real.log center.2 - Real.log (last center) = Real.log 2 := by
  rw [show last center = 1/7 by norm_num [last,center]]
  unfold center
  simp only
  rw [← Real.log_div (by norm_num) (by norm_num),← Real.log_div (by norm_num) (by norm_num)]
  norm_num
  have h := Real.log_pow (2:ℝ) 2
  norm_num at h
  exact h

set_option maxHeartbeats 1400000 in
theorem derivative : HasFDerivAt read (jac : Plane →L[ℝ] Plane) center := by
  have x := hasFDerivAt_fst (𝕜:=ℝ) (p:=center)
  have y := hasFDerivAt_snd (𝕜:=ℝ) (p:=center)
  have z : HasFDerivAt last _ center :=
    ((hasFDerivAt_const (𝕜:=ℝ) (1:ℝ) center).sub x).sub y
  have xp : 0 < center.1 := by norm_num [center]
  have yp : 0 < center.2 := by norm_num [center]
  have zp : 0 < last center := by norm_num [last,center]
  have hp : (0:ℝ) < 1/3 := by norm_num
  have ht : (1/2:ℝ) ∈ Set.Ioo (0:ℝ) 1 := by constructor <;> norm_num
  have a := (Real.hasDerivAt_mul_log xp.ne').comp_hasFDerivAt center x
  have b := (Real.hasDerivAt_mul_log yp.ne').comp_hasFDerivAt center y
  have c := (Real.hasDerivAt_mul_log zp.ne').comp_hasFDerivAt center z
  have a' := (atom_hasDerivAt hp ht xp.le).comp_hasFDerivAt center x
  have b' := (atom_hasDerivAt hp ht yp.le).comp_hasFDerivAt center y
  have c' := (atom_hasDerivAt hp ht zp.le).comp_hasFDerivAt center z
  have e := ((((a.add b).add c).const_add (Real.log 3)).const_smul (Real.log 2)⁻¹)
  have g := (a'.add b').add c'
  rw [funext direct]
  simp_rw [div_eq_inv_mul _ (Real.log 2)]
  apply (e.prodMk g).congr_fderiv
  apply ContinuousLinearMap.ext
  intro h
  apply Prod.ext
  · have h2 : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
    simp [jac]
    field_simp
    linear_combination h.1 * log_ratios.1 + h.2 * log_ratios.2
  · norm_num [jac,rowX,rowY,Unified.slope,last,center]
    ring

def interior (v : Plane) : Prop := 0 < v.1 ∧ 0 < v.2 ∧ 0 < last v

theorem interior_law {v : Plane} (h : interior v) :
    Examples.Valid (law v) ∧ ∀ i, 0 < law v i := by
  have ok : ∀ i, 0 < law v i := by
    intro i
    fin_cases i
    · exact h.1
    · exact h.2.1
    · exact h.2.2
  refine ⟨⟨fun i => (ok i).le,?_⟩,ok⟩
  rw [Fin.sum_univ_three]
  change v.1+v.2+(1-v.1-v.2) = 1
  ring

/-- The analytic inverse is defined on a genuine open ball of pairs
(entropy deficit in bits, equal-prior gain). -/
theorem independent :
    ∃ (r : ℝ) (ψ : Plane → Plane), 0 < r ∧ ψ (read center) = center ∧
      ∀ w, dist w (read center) < r →
        interior (ψ w) ∧ ContDiffAt ℝ ω ψ w ∧ read (ψ w) = w := by
  have ho : (1 : WithTop ℕ∞) ≤ ω := by exact le_top
  let ψ := regular.localInverse derivative ho
  have e : ψ (read center) = center := regular.localInverse_apply_image derivative ho
  have reg : ContDiffAt ℝ ω ψ (read center) := regular.to_localInverse derivative ho
  have near : ∀ᶠ w in 𝓝 (read center), read (ψ w) = w :=
    (regular.hasStrictFDerivAt' derivative ho).eventually_right_inverse
  have inside : ∀ᶠ w in 𝓝 (read center), interior (ψ w) := by
    have h := reg.continuousAt
    have hl : ContinuousAt (fun w => last (ψ w)) (read center) :=
      ((continuousAt_const.sub h.fst).sub h.snd)
    exact (continuousAt_const.eventually_lt h.fst (by rw [e]; norm_num [center])).and
      ((continuousAt_const.eventually_lt h.snd (by rw [e]; norm_num [center])).and
        (continuousAt_const.eventually_lt hl (by rw [e]; norm_num [last,center])))
  have hh := inside.and ((reg.eventually (by simp)).and near)
  obtain ⟨r,rp,b⟩ := Metric.eventually_nhds_iff.mp hh
  exact ⟨r,ψ,rp,e,fun _ hw => b hw⟩

end Unified.Chart
