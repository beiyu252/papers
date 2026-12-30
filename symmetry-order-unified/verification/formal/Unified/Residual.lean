import Unified.Law

/-! An independent minimax definition of the ordered component.
The inner player optimizes the extra gain after the template is fixed. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw
open scoped ComplexOrder

variable {ι g : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {A B : Mat ι} {U : g → Mat ι} {t : ℝ}

def increments (A : Mat ι) (t : ℝ) (C : Mat ι) : Set ℝ :=
  {z | ∃ Y : Mat ι, Y.IsHermitian ∧ value A t (C+Y) - value A t C = z}

def residuals (A : Mat ι) (U : g → Mat ι) (t : ℝ) : Set ℝ :=
  {z | ∃ C : Mat ι, C.IsHermitian ∧ (∀ i, Commute C (U i)) ∧
    IsGreatest (increments A t C) z}

theorem best_increment (ha : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    {C : Mat ι} (hc : C.IsHermitian) :
    IsGreatest (increments A t C)
      (gain ha.1.isHermitian.eigenvalues t - value A t C) := by
  obtain ⟨Y,hy,_,he⟩ := value_witness ha ht
  refine ⟨⟨Y-C,hy.sub hc,by rw [add_sub_cancel, he]⟩, ?_⟩
  rintro z ⟨X,hx,rfl⟩
  exact sub_le_sub (value_bound ha ht (hc.add hx)) le_rfl

variable [Fintype g] {w : g → ℝ}

theorem minimax_order (h : Average A B U w) (ha : State A) (hb : State B)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    IsLeast (residuals A U t)
      (gain ha.1.isHermitian.eigenvalues t - gain hb.1.isHermitian.eigenvalues t) := by
  have r := (restricted_optimum h ha hb ht).1
  obtain ⟨C,hc,hu,he⟩ := r.1
  refine ⟨⟨C,hc,hu,he ▸ best_increment ha ht hc⟩,?_⟩
  rintro z ⟨D,hd,hv,hz⟩
  rw [hz.unique (best_increment ha ht hd)]
  exact sub_le_sub_left (r.2 ⟨D,hd,hv,rfl⟩) _

theorem gain_nonneg (ha : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    0 ≤ gain ha.1.isHermitian.eigenvalues t := by
  have h := value_bound ha ht (show (0 : Mat ι).IsHermitian from isHermitian_zero)
  simpa [value, reading] using h

theorem integral_nonnegative {f : ℝ → ℝ} (h : ∀ t ∈ Set.Ioo (0:ℝ) 1, 0 ≤ f t) :
    0 ≤ (∫ t in (0:ℝ)..1, f t) / Real.log 2 := by
  apply div_nonneg _ (Real.log_pos (by norm_num : (1:ℝ) < 2)).le
  rw [intervalIntegral.integral_of_le zero_le_one, MeasureTheory.integral_Ioc_eq_integral_Ioo]
  exact MeasureTheory.setIntegral_nonneg measurableSet_Ioo (fun x hx => h x hx)

theorem components_nonnegative (h : Average A B U w) (ha : State A) (hb : State B) :
    0 ≤ symmetricInfo hb.1.isHermitian ∧ 0 ≤ orderedInfo ha.1.isHermitian hb.1.isHermitian := by
  obtain ⟨hs,ho⟩ := integrated_components h ha hb
  rw [← hs, ← ho]
  exact ⟨integral_nonnegative (fun _ ht => div_nonneg (gain_nonneg hb ht) ht.1.le),
    integral_nonnegative (fun _ ht => div_nonneg (restricted_optimum h ha hb ht).2 ht.1.le)⟩

end Unified
