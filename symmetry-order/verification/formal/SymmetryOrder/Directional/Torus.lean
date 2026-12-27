import SymmetryOrder.Directional.Release

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Branch

/-!
# Einstein and scalar equations, including the joining slice

We use proper time, a flat homogeneous spatial metric a²δ on T³,
the canonical scalar and 8πG=1. These are component equations.
The parameter b does not occur in either the equations or the potential.
-/

def density (x y : ℝ) := y^2/2 + V x
def pressure (x y : ℝ) := y^2/2 - V x

structure EinsteinScalar (a H f y : ℝ → ℝ) : Prop where
  positive : ∀ t, 0 < a t
  geometry : ∀ t, HasDerivAt a (H t * a t) t
  field : ∀ t, HasDerivAt f (y t) t
  constraint : ∀ t, 3*H t^2 = density (f t) (y t)
  spatial : ∀ t, HasDerivAt H (-(3*H t^2+pressure (f t) (y t))/2) t
  scalar : ∀ t, HasDerivAt y (-3*H t*y t - deriv V (f t)) t

theorem dominant (x y : ℝ) :
    13/7 ≤ density x y ∧ |pressure x y| ≤ density x y := by
  unfold pressure density
  rw [abs_le]
  refine ⟨?_,?_,?_⟩ <;> linarith [floor_bound x,sq_nonneg y]

theorem on_field (b t : ℝ) :
    shift (φ b t) = rate b t ∧ root (φ b t) = u b t := by
  have e : root (φ b t) = u b t := read_fourth (gate_nn _)
  refine ⟨?_,e⟩
  rw [shift,power,e,φ,rate]
  ring

theorem balance (b t : ℝ) : 3*rate b t^2 = density (φ b t) (speed b t) := by
  obtain ⟨h,e⟩ := on_field b t
  rw [density,V,h,power,e,φ,speed]
  ring

theorem solves (b : ℝ) : EinsteinScalar (scale b) (rate b) (φ b) (speed b) := by
  refine ⟨fun t => exp_pos _,d_scale b,d_field b,balance b,?_,?_⟩
  · intro t
    rw [balance,density,pressure]
    convert d_rate b t using 1
    ring
  · intro t
    obtain ⟨h,e⟩ := on_field b t
    rw [(dV _).deriv,force,h,e,speed]
    convert d_speed b t using 1
    ring

/-- The full homogeneous Cauchy tuple. We also keep the matter variables. -/
def data (t b : ℝ) := (scale b t,rate b t,φ b t,speed b t)

theorem waiting {b t : ℝ} (ht : t ≤ b) :
    data t b = (exp (-t),(-1:ℝ),(0:ℝ),(0:ℝ)) := by
  have e : u b t = 0 := gate_zero (sub_nonpos.2 ht)
  norm_num [data,scale,rate,φ,speed,e]

theorem separate {b c t : ℝ} (hb : b < t) (hc : t ≤ c) :
    rate b t < rate c t ∧ scale b t < scale c t ∧ data t b ≠ data t c := by
  have h : 0 < t-b := by linarith
  have e : u c t = 0 := gate_zero (sub_nonpos.2 hc)
  have f : 0 < u b t := by rwa [u,gate_pos h]
  have q : rate b t < rate c t := by
    norm_num [rate,e]
    linarith [pow_pos f 7]
  have a : scale b t < scale c t := by
    rw [scale,scale,exp_lt_exp,e]
    norm_num
    linarith [pow_pos f 8]
  exact ⟨q,a,fun he => a.ne (congrArg Prod.fst he)⟩

theorem branching {b c : ℝ} (h : b < c) :
    EinsteinScalar (scale b) (rate b) (φ b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (φ c) (speed c) ∧
    (∀ t ≤ b, data t b = data t c) ∧ data c b ≠ data c c :=
  ⟨solves _,solves _,fun _ ht => (waiting ht).trans (waiting (ht.trans h.le)).symm,
    (separate h le_rfl).2.2⟩

end SymmetryOrder.Directional.Branch
