import SymmetryOrder.Gravity.GravitationalEnergy
import SymmetryOrder.Gravity.Gyroscope

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.EinsteinInput

/-!
# Actual spin records in the original metric

The times sampled along the orbit can vary arbitrarily. In a fixed
spatial metric, the radial field equation fixes precisely the connection
entries needed by the experiment. There is no assumption on the rate of
the clock, the mass, or the numerical value of the instrument.
-/

open Real Frame Frame.Axis
variable {G : ℝ} {T : Type*} (S : T → EinsteinInput G) (t₀ : T)

def atEquator (A : EinsteinInput G) (x : ℝ) := A.g.jet A.t x (π/2)

def flight (P : Apparatus G) (σ : ℝ → T) (x l : ℝ) : Prop :=
  ∃ d : Turn, d.Valid (fun τ => (S (σ τ)).atEquator x) ((S t₀).g.r x) ∧
    l = d.reading P ((S t₀).g.r x)

variable (fixed : ∀ t x, 0 < x → (S t).g.r x^2 = (S t₀).g.r x^2)
include fixed

theorem connection_fixed (t : T) {x : ℝ} (hx : 0 < x) :
    ((S t).atEquator x).connection = ((S t₀).atEquator x).connection := by
  let D := (S t).data
  let E := (S t₀).data
  have hr (u : ℝ) (hu : 0 < u) : D.r u^2 = E.r u^2 := by
    rw [show D.r u = _ from (S t).r_eq hu,show E.r u = _ from (S t₀).r_eq hu]
    exact fixed _ _ hu
  have hx' : D.x x = E.x x := by rw [Data.x,Data.x,D.radius_unique hr _ hx]
  have hq := D.fixed_q hr _ (D.x_pos hx)
  rw [hx'] at hq
  have ha : (D.J (D.x x)).a = (E.J (E.x x)).a := by
    rw [D.acceleration_eq (D.x_pos hx),E.acceleration_eq (E.x_pos hx),hx',hq]
  rw [hx'] at ha
  have hg (i j k : Axis) :
      (D.equator x).gamma i j k = (E.equator x).gamma i j k := by
    cases i <;> cases j <;> cases k <;>
      simp only [Jet.gamma,Data.equator,localFrame,ha,hx',hq]
  rw [atEquator,atEquator,← (S t).equator_eq hx,← (S t₀).equator_eq hx]
  change (D.equator x).connection = (E.equator x).connection
  funext γ v Y k
  simp only [Jet.connection,hg]

theorem flight_station (P : Apparatus G) (σ : ℝ → T) {x l : ℝ} (hx : 0 < x)
    (h : flight S t₀ P σ x l) : (S t₀).station P x l := by
  obtain ⟨d,hd,rfl⟩ := h
  have hh : d.Valid (fun _ => (S t₀).atEquator x) ((S t₀).g.r x) :=
    d.transfer hd (fun τ => connection_fixed S t₀ fixed (σ τ) hx)
  have hc : ((S t₀).atEquator x).c = 0 := by
    rw [atEquator,← (S t₀).equator_eq hx]
    rfl
  refine Or.inl ⟨d.γ,d.v,hh.future,hh.forward.ne',hh.norm,hh.free 0,?_⟩
  rw [Turn.reading,d.one_turn hh hc]
  rfl

theorem flight_exists (P : Apparatus G) (σ : ℝ → T) {x : ℝ} (hx : 0 < x)
    (hm : 0 < (S t₀).data.spatial.enclosed ((S t₀).data.x x)) :
    flight S t₀ P σ x ((S t₀).data.spatial.enclosed ((S t₀).data.x x)) := by
  let A := S t₀
  obtain ⟨γ,v,hg,hv,hs,hn,hf,ht,hr⟩ := A.data.spinning P hx hm
  obtain ⟨d,hd,rfl,rfl⟩ := Turn.exists_turn (A.data.r_pos hx) hg hv hs hn hf ht
  refine ⟨d,?_,?_⟩
  · change d.Valid _ (A.g.r x)
    rw [← A.r_eq hx]
    apply d.transfer hd
    intro τ
    rw [A.equator_eq hx]
    exact (connection_fixed S t₀ fixed (σ τ) hx).symm
  · change A.data.spatial.enclosed (A.data.x x) = d.reading P (A.g.r x)
    rw [Turn.reading,← A.r_eq hx,d.one_turn hd rfl]
    exact hr.symm

end Radial.EinsteinInput

end SymmetryOrder

end
