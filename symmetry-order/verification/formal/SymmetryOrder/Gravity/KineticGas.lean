import SymmetryOrder.Gravity.Redshift
import SymmetryOrder.Prediction.Calibration

noncomputable section

open Real

namespace SymmetryOrder.Radial.Kinetic

open ProperRound Frame Frame.Axis Prediction Prediction.Analyzer

/-!
# From calibrated prediction to the scale law for a collisionless mixture

The input at each epoch is the normal Einstein equation with a local
kinetic stress, not a statement about the change in total energy.
The occupation labels require separate reversible tracking. Arbitrary
mixing or creation of particles is not covered by that premise.
-/

structure Gas (ι : Type*) where
  m : ι → ℝ
  k : ι → ℝ
  count : ℝ → ι → ℝ
  positive : ∀ t i, 0 ≤ count t i

namespace Gas

variable {ι : Type*} (b : Gas ι)

def experiment (t : ℝ) (i : ι) := meter (b.count t i) 0
def weights (t : ℝ) (i : ι) := decode (info (b.experiment t i))

def stable (r t : ℝ) := ∀ i, (b.experiment r i).comparable (b.experiment t i)
def invariant (r t : ℝ) := ∀ i, info (b.experiment r i) = info (b.experiment t i)

theorem occupancy (t : ℝ) : b.weights t = b.count t := by
  funext i
  exact memory (b.positive t i) (Trial.identical _)

theorem predict {r t : ℝ} (h : b.stable r t) : b.invariant r t :=
  fun i => Trial.match_sum (h i) fixed fixed

theorem calibrated {r t : ℝ} (h : b.invariant r t) :
    b.weights r = b.count t := by
  rw [← b.occupancy t]
  funext i
  rw [weights,weights,h]

/-- A sufficient microscopic condition. Each sector can have its own
finite population. Particle labels are transported bijectively, with
unchanged statistical weights. This condition need not hold for a
general isolated system. -/
theorem tracking {r t : ℝ} {α β : ι → Type*} [∀ i, Fintype (α i)] [∀ i, Fintype (β i)]
    (e : ∀ i, α i ≃ β i) (u : ∀ i, α i → ℝ) (v : ∀ i, β i → ℝ)
    (h : ∀ i x, u i x = v i (e i x)) (hr : ∀ i, b.count r i = ∑ x, u i x)
    (ht : ∀ i, b.count t i = ∑ x, v i x) : b.stable r t := by
  intro i
  rw [experiment,experiment,hr,ht,Fintype.sum_equiv (e i) (u i) (v i) (h i)]
  exact Trial.identical _

variable [Fintype ι]

def spectrum (n : ι → ℝ) (s : ℝ) :=
  ∑ i, n i * energy (b.m i) (b.k i) s

def forecast (r s : ℝ) := 2/(3*π) * b.spectrum (b.weights r) s

def source (a : ℝ → ℝ) (G t : ℝ) :=
  0 < a t ∧ DifferentiableAt ℝ a t ∧ DifferentiableAt ℝ (deriv a) t ∧
  (metric a).einstein t (π/2) (π/2) time time =
    8*π*G * (b.spectrum (b.count t) (a t) / Friedmann.vol (a t))

variable {a : ℝ → ℝ} {G r t : ℝ}

theorem constraint_mass (hg : 0 < G) (h : b.source a G t) :
    (metric a).mass G t (π/2) = 2/(3*π) * b.spectrum (b.count t) (a t) := by
  obtain ⟨ha,h₁,h₂,he⟩ := h
  have hχ : 0 < sin (π/2) := by simp
  have eq := field hg ha h₁ h₂ hχ hχ.ne'
  rw [eq,diagonalField] at he
  have hd := mul_left_cancel₀ (by positivity : 8*π*G ≠ 0) he
  rw [constraint hg ha,hd,Real.sin_pi_div_two]
  unfold Friedmann.vol
  field_simp
  ring

/-- With the scale now measured, only the earlier prediction gains
are used to recover the geometric mass at the later epoch. -/
theorem information_mass (hg : 0 < G) (ht : b.source a G t) (h : b.invariant r t) :
    (metric a).mass G t (π/2) = b.forecast r (a t) := by
  rw [b.constraint_mass hg ht,forecast,b.calibrated h]

theorem spectrum_band {u v : ℝ} (hu : 0 < u) (hv : u ≤ v) (r : ℝ) :
    u/v * b.forecast r u ≤ b.forecast r v ∧ b.forecast r v ≤ b.forecast r u := by
  have hc : 0 ≤ 2/(3*π) := by positivity
  unfold forecast spectrum
  rw [b.occupancy,mul_left_comm (u/v)]
  constructor
  · apply mul_le_mul_of_nonneg_left _ hc
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left (band hu hv _ _).1 (b.positive r i)
  · apply mul_le_mul_of_nonneg_left _ hc
    exact Finset.sum_le_sum fun i _ =>
      mul_le_mul_of_nonneg_left (band hu hv _ _).2 (b.positive r i)

theorem scale_law (hg : 0 < G) (hr : b.source a G r) (ht : b.source a G t)
    (hc : b.stable r t) (ha : a r ≤ a t) :
    let M := fun u => (metric a).mass G u (π/2)
    b.invariant r t ∧ M t = b.forecast r (a t) ∧
    a r/a t * M r ≤ M t ∧ M t ≤ M r ∧ (a r = a t → M r = M t) := by
  have hi := b.predict hc
  have e := b.information_mass hg ht hi
  have d := b.information_mass hg hr (r := r) (fun _ => rfl)
  refine ⟨hi,e,?_⟩
  dsimp only
  rw [e,d]
  have hb := b.spectrum_band hr.1 ha r
  exact ⟨hb.1,hb.2,fun eq => by rw [eq]⟩

end Gas

end SymmetryOrder.Radial.Kinetic
