import SymmetryOrder.Gravity.History
import SymmetryOrder.Gravity.FiniteInformation

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-! # Realizing the inputs of the end-to-end theorem on actual cluster profiles -/

open Frame Frame.Axis Field Real
namespace Cluster
variable {G : ℝ} (C : Cluster G)

def laboratory (x : ℝ) := (ofCluster C).jet (radius x) 0

lemma local_q {x : ℝ} (hx : 0 < x) : (ofCluster C).q (radius x) = C.q x := by
  simp [Source.q,Source.u,ofCluster,q,u,radius_cube hx.le]

lemma local_dq {x : ℝ} (hx : 0 < x) :
    _root_.deriv (ofCluster C).q (radius x) = 3*radius x^2*C.dq x := by
  have hr := radius_pos hx
  have he : (fun t => C.q (t^3)) =ᶠ[𝓝 (radius x)] (ofCluster C).q := by
    filter_upwards [lt_mem_nhds hr] with r hr'
    simp [Source.q,Source.u,ofCluster,q,u,Source.radius_cube' hr']
  have h : HasDerivAt (fun t => t^3) (3*radius x^2) (radius x) := by
    simpa using (hasDerivAt_id' (radius x)).pow 3
  have hh : HasDerivAt C.q (C.dq x) (radius x ^ 3) := by
    rw [radius_cube hx.le]
    exact C.q_deriv hx
  rw [((hh.comp (h := fun t => t^3) (radius x) h).congr_of_eventuallyEq he.symm).deriv]
  ring

lemma laboratory_frame {x : ℝ} (hx : 0 < x) :
    localFrame C.q C.dq C.laboratory x = C.laboratory x := by
  have hr := radius_pos hx
  simp only [localFrame,laboratory,Source.jet,C.local_q hx,C.local_dq hx]
  congr 1
  field_simp

def data (h : ContinuousOn C.u (Ici 0)) : Data G where
  grav := C.grav
  q := C.q
  dq := C.dq
  J := C.laboratory
  ρ := C.rho
  center := (C.realize h).center
  metric := C.q_cont h
  change := (C.realize h).cd
  smooth := fun _ hx => C.q_deriv hx
  increasing := fun _ hx => C.q_pos hx
  weak := (C.realize h).weak
  matter := fun _ hx => (C.dominant_energy hx).1
  normal := fun x hx => by
    rw [C.laboratory_frame hx,laboratory,((ofCluster C).components (radius_pos hx) 0).1]
    simp [Source.density,ofCluster,rho,radius_cube hx.le]
  radial := fun _ hx => by
    rw [C.laboratory_frame hx]
    exact ((ofCluster C).components (radius_pos hx) 0).2.2.1

lemma data_slice (h : ContinuousOn C.u (Ici 0)) : (C.data h).spatial = C.realize h := rfl

theorem data_energy (h : ContinuousOn C.u (Ici 0)) : (C.data h).massEnergy = C.energy :=
  (C.data h).massEnergy_eq.trans (C.realized_energy h)

theorem data_total (h : ContinuousOn C.u (Ici 0)) : (C.data h).reading = C.total :=
  ((C.data h).spatial.information_eq _).trans (C.realized_curve h)

theorem data_channels (h : ContinuousOn C.u (Ici 0)) :
    (C.data h).spatial.symmetry C.laboratory = C.DS ∧
    (C.data h).spatial.order C.laboratory = C.DO := by
  rw [data_slice,Slice.symmetry_cluster,Slice.order_cluster]
  constructor <;> funext s <;> apply integralPlus_congr <;> intro x hx
  · simp only [weight,A,(C.realize h).q_eq hx,(C.realized h hx).2]
    rfl
  · simp only [weight,B,(C.realize h).q_eq hx,(C.realized h hx).1,(C.realized h hx).2]
    rfl

end Cluster

end Radial

end SymmetryOrder

end
