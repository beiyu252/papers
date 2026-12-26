import SymmetryOrder.Gravity.MetricVolume

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Variation

/-!
# Local stress directly from the Lagrangian (§§18.1, 20.2)

For pullback diagonal B, the perturbed scalar X is B contracted with
the inverse metric. Stress is defined by -2 times the first variation
of the density in every direction H in the orthonormal frame.
-/

open Real

def stress (B : Diag) (L : ℝ → ℝ) (T : Diag) :=
  ∀ H : Four, HasDerivAt (fun t : ℝ => panel H t * L (pair B (eta + t • H)))
    (-pair T H/2) 0

lemma pair_deriv (B : Diag) (H : Four) :
    HasDerivAt (fun t : ℝ => pair B (eta + t • H)) (pair B H) 0 := by
  have h (t : ℝ) : pair B (eta + t • H) = pair B eta + t*pair B H := by
    simp only [pair,Finset.mul_sum,← Finset.sum_add_distrib,Matrix.add_apply,
      Matrix.smul_apply,smul_eq_mul]
    apply Finset.sum_congr rfl
    intros
    ring
  simp_rw [h]
  simpa using (((hasDerivAt_id' (0:ℝ)).mul_const (pair B H)).const_add (pair B eta))

theorem stress_of_deriv {B T : Diag} {L : ℝ → ℝ} {k : ℝ}
    (hd : HasDerivAt L k (pair B eta))
    (ht : ∀ i, T i = -2*k*B i + L (pair B eta)*signature i) : stress B L T := by
  intro H
  have h0 : eta + (0:ℝ) • H = eta := by simp
  have h : HasDerivAt L k (pair B (eta + (0:ℝ) • H)) := by rwa [h0]
  have hp : panel H 0 = 1 := by simp [panel,det_eta]
  refine ((panel_deriv H).mul (h.comp 0 (pair_deriv B H))).congr_deriv ?_
  have he : pair T H = -2*k*pair B H + L (pair B eta)*pair signature H := by
    simp only [pair,Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [ht i]
    simp only [pair]
    ring
  rw [he,Function.comp_apply,h0,hp]
  ring

def sphere (a : ℝ) : Diag := ![0,1/a^2,1/a^2,1/a^2]
def angular (a : ℝ) : Diag := ![0,0,1/a^2,1/a^2]

lemma sphere_X (a : ℝ) : pair (sphere a) eta = 3/a^2 := by
  simp [pair,sphere,eta,signature,Fin.sum_univ_four]
  ring

lemma angular_X (a : ℝ) : pair (angular a) eta = 2/a^2 := by
  simp [pair,angular,eta,signature,Fin.sum_univ_four]
  ring

def constrained (W : Closed.World) (m X : ℝ) :=
  -3*W.C + (1/2:ℝ)*m*(3-W.a^2*X)

theorem multiplier_variation (W : Closed.World) (X m : ℝ) :
    deriv (fun l => constrained W l X) m = 0 ↔ X = 3/W.a^2 := by
  have hd := ((((hasDerivAt_id' m).const_mul (1/2:ℝ)).mul_const (3-W.a^2*X)).const_add
    (-3*W.C)).deriv
  change deriv (fun l => -3*W.C + (1/2:ℝ)*l*(3-W.a^2*X)) m = 0 ↔ _
  rw [hd,eq_div_iff (pow_ne_zero _ W.size.ne')]
  constructor <;> intro h <;> linarith

theorem constrained_stress (W : Closed.World) (t x : ℝ) :
    stress (sphere W.a) (constrained W (W.multiplier t x))
      ![W.density,W.pressure t x,W.pressure t x,W.pressure t x] := by
  obtain ⟨h₀,_,h₁,h₂⟩ := W.internal_matter t x
  refine stress_of_deriv
    ((((hasDerivAt_id' _).const_mul (W.a^2)).const_sub 3).const_mul
      ((1/2:ℝ)*W.multiplier t x) |>.const_add (-3*W.C)) ?_
  intro i
  rw [sphere_X]
  unfold constrained
  rw [h₀]
  rw [← h₁,← h₂]
  fin_cases i <;> simp [signature,sphere] <;> ring

/-- The unconstrained matter choice in the δ = 0 limit. -/
theorem round_stress {a : ℝ} (ha : 0 < a) (C : ℝ) :
    stress (sphere a) (fun X => -a^2*C*X) ![3*C,-C,-C,-C] := by
  refine stress_of_deriv ((hasDerivAt_id' _).const_mul (-a^2*C)) ?_
  intro i
  rw [sphere_X]
  fin_cases i <;> simp [signature,sphere] <;> field_simp <;> ring

theorem cylinder_stress {a : ℝ} (ha : 0 < a) (C : ℝ) :
    stress (angular a) (fun X => -a^2*C*X/2) ![C,-C,0,0] := by
  refine stress_of_deriv (((hasDerivAt_id' _).const_mul (-a^2*C)).div_const 2) ?_
  intro i
  rw [angular_X]
  fin_cases i <;> simp [signature,angular] <;> field_simp <;> ring

theorem stress_unique {B T T' : Diag} {L : ℝ → ℝ} (h : stress B L T) (h' : stress B L T') :
    T = T' := by
  funext i
  let H : Four := Matrix.of fun j k => if j = i ∧ k = i then (1:ℝ) else 0
  have hp (v : Diag) : pair v H = v i := by simp [pair,H]
  have he := (h H).unique (h' H)
  rw [hp,hp] at he
  linarith

end Radial.Variation

end SymmetryOrder

end
