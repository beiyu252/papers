import Unified.PencilRepresentation

/-! Resolvent coordinates on a compact axis. Divided differences in the
prior recover moments from a set accumulating at just one interior point. -/
noncomputable section
namespace Unified.Pencil
open Set Filter Topology MeasureTheory Cosmos Divergence

def delta (s : Axis) := (s:ℝ) - complement s

def coord (t : ℝ) (s : Axis) := delta s / (t*(s:ℝ)+(1-t)*complement s)

theorem cont_complement : Continuous complement := continuous_const.sub continuous_subtype_val

theorem cont_delta : Continuous delta := by
  unfold delta complement
  fun_prop

theorem cont_coord {t : ℝ} (h : t ∈ Ioo (0:ℝ) 1) : Continuous (coord t) :=
  cont_delta.div (by unfold complement; fun_prop) (fun x => (denom h x).ne')

theorem coord_inj {t : ℝ} (h : t ∈ Ioo (0:ℝ) 1) : Function.Injective (coord t) := by
  intro x y e
  have a := (div_eq_div_iff (denom h x).ne' (denom h y).ne').mp e
  unfold delta complement at a
  exact Subtype.ext (by linarith)

theorem divided {t c : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) (hc : c ∈ Ioo (0:ℝ) 1) (s : Axis) :
    coord t s - coord c s = (c-t) * (coord c s * coord t s) := by
  have p := denom ht s
  have q := denom hc s
  unfold coord
  rw [div_sub_div _ _ p.ne' q.ne',div_mul_div_comm,← mul_div_assoc,
    mul_comm (c*(s:ℝ)+(1-c)*complement s) (t*(s:ℝ)+(1-t)*complement s)]
  congr 1
  unfold delta
  ring

theorem kernel_coord {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) (s : Axis) :
    coord t s = 2*delta s - ((2*t-1)/(1-t))*densityKernel s (complement s) t := by
  have p := denom ht s
  have q := sub_pos.mpr ht.2
  rw [coord,densityKernel,div_mul_div_comm,mul_left_comm (2*t-1) (1-t),
    mul_div_mul_left _ _ q.ne',div_eq_iff p.ne',
    sub_mul (2*delta s),
    div_mul_cancel₀ _ p.ne']
  unfold delta complement
  ring

variable {μ : Measure Axis} {b : ℝ → ℝ}

theorem finite_axis [IsFiniteMeasure μ] {f : Axis → ℝ} (h : Continuous f) :
    Integrable f μ :=
  h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem mass_eq (h : Represents μ b) : (∫ _ : Axis, (1:ℝ) ∂μ) = 2 := by
  letI := h.finite
  have g (s : Axis) : (1:ℝ) = (s:ℝ) + complement s := by unfold complement; ring
  rw [integral_congr_ae (ae_of_all μ g),integral_add (finite_axis continuous_subtype_val)
    (finite_axis cont_complement),h.first,h.second]
  norm_num

theorem centered (h : Represents μ b) : (∫ s, delta s ∂μ) = 0 := by
  letI := h.finite
  unfold delta
  rw [integral_sub (finite_axis continuous_subtype_val)
    (finite_axis cont_complement),h.first,h.second,sub_self]

theorem transform (h : Represents μ b) {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    (∫ s, coord t s ∂μ) = -((2*t-1)/(1-t))*((1-b t/(t*(1-t)))/t) := by
  letI := h.finite
  have k : Integrable (fun s : Axis => densityKernel s (complement s) t) μ :=
    integrable_kernel h.pair ht
  have eq : (1-b t/(t*(1-t)))/t = ∫ s, densityKernel s (complement s) t ∂μ := by
    rw [equivalent_risk h ht]
    exact kernel_profile h.pair ht
  rw [integral_congr_ae (ae_of_all μ (kernel_coord ht)),
    integral_sub ((finite_axis cont_delta).const_mul _) (k.const_mul _),
    integral_const_mul,integral_const_mul,centered h,eq]
  ring

end Unified.Pencil
