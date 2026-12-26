import SymmetryOrder.Gravity.MassFromReadings

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Conservation of binding-corrected gravitational energy

Inputs are a metric, the proper matter density, remaining local frame
coefficients and the field equations. No mass, boundary energy, time
symmetry, spatial asymptotics or convergence hypothesis is part of Data.
The sign and compactness restrictions of §12 are explicit.

The time set has no structure. The proof only compares the unresolved
angular *sums* at different instants. In particular neither summand,
the density nor the binding term has been assumed separately conserved.
-/

open Frame Frame.Axis Real

def localFrame (q dq : ℝ → ℝ) (j : ℝ → Jet) (x : ℝ) : Jet :=
  { j x with
    h := q x / radius x
    rxx := 3*radius x*q x*dq x
    invArea := 1/radius x^2 }

structure Data (G : ℝ) where
  grav : 0 < G
  q : ℝ → ℝ
  dq : ℝ → ℝ
  J : ℝ → Jet
  ρ : ℝ → ℝ
  center : q 0 = 1
  metric : ContinuousOn q (Ici 0)
  change : ContinuousOn dq (Ioi 0)
  smooth : ∀ x > 0, HasDerivAt q (dq x) x
  increasing : ∀ x > 0, 0 < q x
  weak : ∀ x > 0, 2/3 < q x^2
  matter : ∀ x > 0, 0 ≤ ρ x
  normal : ∀ x > 0, (localFrame q dq J x).ein time time = 8*π*G*ρ x
  radial : ∀ x > 0, (localFrame q dq J x).ein ray ray = 0

namespace Data
variable {G : ℝ} (D : Data G)

theorem constraint {x : ℝ} (hx : 0 < x) :
    tangent D.q x + 2*Radial.radial D.q D.dq x = 8*π*G*D.ρ x := by
  have h := D.normal x hx
  rw [Jet.einstein] at h
  simp only [Jet.kt,Jet.kr,localFrame,div_pow] at h
  rw [← h,tangent,Radial.radial,sub_div]
  ring

def spatial : Slice G where
  grav := D.grav
  q := D.q
  dq := D.dq
  center := D.center
  cq := D.metric
  cd := D.change
  diff := D.smooth
  orient := D.increasing
  weak := D.weak
  matter := fun x hx => by
    rw [D.constraint hx]
    exact mul_nonneg (by have := D.grav; positivity) (D.matter x hx)

lemma density_eq {x : ℝ} (hx : 0 < x) : D.spatial.density x = D.ρ x := by
  have hg := D.grav
  change (tangent D.q x + 2*Radial.radial D.q D.dq x)/(8*π*G) = _
  rw [D.constraint hx,mul_div_cancel_left₀ _ (by positivity)]

def massEnergy := integralPlus (fun x => D.q x * (D.spatial.properVolume x * D.ρ x))
def localEnergy := integralPlus (fun x => D.spatial.properVolume x * D.ρ x)
def binding := integralPlus (fun x => (1-D.q x) * (D.spatial.properVolume x * D.ρ x))

def reading := D.spatial.symmetry D.J + D.spatial.order D.J

lemma massEnergy_eq : D.massEnergy = D.spatial.gravitating := by
  symm
  apply integralPlus_congr
  intro x hx
  rw [D.density_eq hx]
  rfl

theorem accounting : D.massEnergy + D.binding = D.localEnergy := by
  have h1 : D.spatial.properMatter = D.localEnergy := by
    apply integralPlus_congr
    intro x hx
    rw [D.density_eq hx]
  have h2 : D.spatial.binding = D.binding := by
    apply integralPlus_congr
    intro x hx
    rw [D.density_eq hx]
    rfl
  rw [massEnergy_eq,← h1,← h2]
  exact D.spatial.proper_split

theorem recovery : Tendsto (estimate G D.reading) atTop (𝓝 D.massEnergy) := by
  rw [massEnergy_eq]
  exact (D.spatial.eq24 (Gauge.standard D.grav) D.J).2.2.2.1

theorem spin (A : Gauge G) : Tendsto (fun x => ENNReal.ofReal (D.spatial.calibrated A x))
    atTop (𝓝 D.massEnergy) := by
  rw [massEnergy_eq]
  exact D.spatial.calibrated_limit A

theorem physical_orbit (A : Gauge G) {x : ℝ} (hx : 0 < x) (hm : 0 < D.spatial.enclosed x) :
    let K := localFrame D.q D.dq D.J x
    ∃ γ v : ℝ, 0 < γ ∧ 0 < v ∧ v^2 < 1/4 ∧ γ^2*(1-v^2) = 1 ∧
      K.acceleration γ v = 0 ∧
      A.F (radius x) ((K.coupling γ v/(γ*v/radius x))^2) = D.spatial.enclosed x :=
  D.spatial.free_orbit A hx hm D.J (D.radial x hx)

/-- Equality for all sufficiently large scales suffices. -/
theorem same_energy {U : Data G} (he : D.reading =ᶠ[atTop] U.reading) :
    D.massEnergy = U.massEnergy := by
  apply tendsto_nhds_unique_of_eventuallyEq D.recovery U.recovery
  filter_upwards [he] with s hs
  rw [estimate,estimate,hs]

theorem static_reading {U : Data G} (he : ∀ x > 0, D.q x = U.q x) :
    D.reading = U.reading := by
  have hd (x : ℝ) (hx : 0 < x) : D.dq x = U.dq x := by
    have h : D.q =ᶠ[𝓝 x] U.q := (lt_mem_nhds hx).mono (fun y hy => he y hy)
    exact ((D.smooth x hx).congr_of_eventuallyEq h.symm).unique (U.smooth x hx)
  change D.spatial.information D.J = U.spatial.information U.J
  rw [Slice.information_eq,Slice.information_eq]
  funext s
  unfold Slice.measured spectrum
  congr 1 <;> apply integralPlus_congr <;> intro x hx <;>
    simp only [Slice.anisotropic,Slice.isotropic,Slice.kt,Slice.kr,tangent,Radial.radial,
      spatial,he x hx,hd x hx]

end Data

end Radial

end SymmetryOrder

end
