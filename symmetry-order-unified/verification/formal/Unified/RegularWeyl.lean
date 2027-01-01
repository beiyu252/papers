import Unified.WeylRelations
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-! Regularity on every one-parameter subgroup and arbitrary Hilbert
vectors follows from the Gaussian overlap. -/
noncomputable section
namespace Unified.Coherent
open Slab Filter Topology Set
open scoped ComplexInnerProductSpace

variable {I H : Type*} {d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

theorem homogeneity (d : I → ℝ) (x : Phase I) (r : ℝ) : size d (r • x) = r^2 * size d x := by
  have e (i : I) : cost (d i) ((r • x) i) = r^2 * cost (d i) (x i) := by
    simp [cost]
    ring
  simp only [size,e,mul_finsum]

theorem continuous_phase : Continuous phase := by unfold phase; fun_prop

theorem bracket_line (x y : Phase I) (t s : ℝ) :
    symp (t • x+y) (s • x+y) = (t-s)*symp x y := by
  rw [plus_left,plus_right,plus_right,scale_left,scale_left,anti x (s • x),
    scale_left,Slab.self,Slab.self,anti y (s • x),scale_left]
  ring

variable (G : Family d H)

theorem ket_line (x y : Phase I) : Continuous fun t : ℝ => G.ket (t • x+y) := by
  apply continuous_iff_continuousAt.mpr
  intro s
  have cc : Continuous (fun t : ℝ => ⟪G.ket (t • x+y),G.ket (s • x+y)⟫) := by
    simp only [G.overlap,kernel,amplitude,add_sub_add_right_eq_sub,← sub_smul,
      homogeneity,bracket_line]
    apply Continuous.mul _ (continuous_phase.comp (by fun_prop))
    fun_prop
  have h : Continuous (fun t : ℝ => ‖G.ket (t • x+y)-G.ket (s • x+y)‖^2) := by
    simp only [norm_sub_sq (𝕜 := ℂ),ket_norm]
    have c := Complex.continuous_re.comp cc
    exact (continuous_const.sub (continuous_const.mul c)).add continuous_const
  have cv := Real.continuous_sqrt.comp h
  simp only [Function.comp_def,Real.sqrt_sq (norm_nonneg _)] at cv
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  simpa only [sub_self,norm_zero] using cv.tendsto s

theorem Weyl_on_span (x : Phase I) {v : H}
    (h : v ∈ Submodule.span ℂ (range G.ket)) :
    Continuous fun t : ℝ => G.W (t • x) v := by
  induction h using Submodule.span_induction with
  | zero => simp only [map_zero]; exact continuous_const
  | add a b _ _ ha hb => simp only [map_add]; exact ha.add hb
  | smul r z _ hz => simp only [map_smul]; exact continuous_const.smul hz
  | mem v hv =>
    obtain ⟨z,rfl⟩ := hv
    simp only [G.action,twist,scale_left]
    exact (continuous_phase.comp (by fun_prop)).smul (ket_line G x z)

theorem strong (x : Phase I) (v : H) : Continuous fun t : ℝ => G.W (t • x) v := by
  obtain ⟨y,mem,lim⟩ := mem_closure_iff_seq_limit.mp (G.total v)
  have eq : TendstoUniformly (fun n t => G.W (t • x) (y n))
      (fun t : ℝ => G.W (t • x) v) atTop := by
    rw [Metric.tendstoUniformly_iff]
    intro ε he
    filter_upwards [Metric.tendsto_nhds.mp lim ε he] with n h t
    rw [dist_eq_norm,← map_sub,Weyl_norm,← dist_eq_norm,dist_comm]
    exact h
  exact eq.continuous (Eventually.of_forall fun n => Weyl_on_span G x (mem n))

end Unified.Coherent
