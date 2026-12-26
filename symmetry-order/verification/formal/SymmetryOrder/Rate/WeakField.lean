import SymmetryOrder.Rate.Mixing
import SymmetryOrder.Gravity.Orbit

noncomputable section

open Real Filter
open scoped Topology

namespace SymmetryOrder.Rate

open Radial Radial.Frame Radial.Frame.Axis

/-!
# Fixing the local response by a weak circular orbit

z is the squared physical speed. Only the Newtonian coefficient of
the local reading as z approaches zero from above is supplied.
-/

def slope (z : ℝ) := √(1/(1+2*z))

theorem from_orbit (J : Jet) {R q γ v : ℝ} (hr : 0 < R) (hq : 0 < q) (hg : 0 < γ)
    (h : J.h = q/R) (k : J.kt = (1-q^2)/R^2) (pr : J.ein ray ray = 0)
    (free : J.acceleration γ v = 0) : q = slope (v^2) := by
  rw [J.geodesic] at free
  have h₁ := sub_eq_zero.mp ((mul_eq_zero.mp free).resolve_left (pow_pos hg _).ne')
  rw [J.einstein] at pr
  change 2*J.a*J.h - J.kt = 0 at pr
  rw [h₁,h,k] at pr
  field_simp at pr
  unfold slope
  apply (sq_eq_sq₀ hq.le (sqrt_nonneg _)).mp
  rw [sq_sqrt (by positivity),eq_div_iff (by positivity : 1+2*v^2 ≠ 0)]
  linarith

def bench (F : ℝ → ℝ → ℝ) (z : ℝ) := F (slope z) (-(slope z))/z

theorem weak {F : ℝ → ℝ → ℝ} {k : ℝ}
    (h : ∀ z : ℝ, 0 < z → F (slope z) (-(slope z)) = k*(1-slope z^2)) :
    Tendsto (bench F) (𝓝[>] 0) (𝓝 (2*k)) := by
  have hc : ContinuousAt (fun z : ℝ => 2*k/(1+2*z)) 0 := by fun_prop (disch := norm_num)
  have he : Tendsto (fun z : ℝ => 2*k/(1+2*z)) (𝓝[>] 0) (𝓝 (2*k)) := by
    simpa using hc.continuousWithinAt (s := Set.Ioi 0) |>.tendsto
  apply he.congr'
  filter_upwards [self_mem_nhdsWithin] with z hz
  change 0 < z at hz
  rw [bench,h z hz,slope,sq_sqrt (by positivity)]
  field_simp
  ring

structure Standard (G R : ℝ) (F : ℝ → ℝ → ℝ) : Prop extends Mixing F where
  flatSphere : F 1 (-1) = 0
  weakOrbit : Tendsto (bench F) (𝓝[>] 0) (𝓝 (R/G))

variable {G R : ℝ} {F : ℝ → ℝ → ℝ}

theorem Standard.unique (h : Standard G R F) (p q : ℝ) :
    F p q = R/(2*G)*(1+p*q) := by
  have he := weak (F := F) (k := F 0 0) (fun z _ => by rw [h.flat h.flatSphere]; ring)
  have eq := tendsto_nhds_unique he h.weakOrbit
  have heq : F 0 0 = R/(2*G) := by rw [mul_comm (2:ℝ) G,← div_div]; linarith
  rw [h.flat h.flatSphere,heq]

def model (G R p q : ℝ) := R/(2*G)*(1+p*q)

theorem standard (G R : ℝ) : Standard G R (model G R) := by
  refine ⟨example_response _,by simp [model],?_⟩
  rw [show R/G = 2*(R/(2*G)) by rw [mul_comm (2:ℝ) G,← div_div]; ring]
  exact weak (fun z _ => by unfold model; ring)

/-- Same reading on *every* untrapped round orbit, even far from the
weak limit. Normal boosts alone cannot fix the trapped branch. -/
def extra (G R p q : ℝ) := model G R p q + R/G*(max (p*q) 0)^2

theorem beyond (hg : 0 < G) (hr : 0 < R) :
    (∀ p q k : ℝ, k ≠ 0 → extra G R (k*p) (q/k) = extra G R p q) ∧
    (∀ p q, p*q ≤ 0 → extra G R p q = model G R p q) ∧
    Tendsto (bench (extra G R)) (𝓝[>] 0) (𝓝 (R/G)) ∧
    model G R 1 1 < extra G R 1 1 ∧ ¬ Mixing (extra G R) := by
  have ha : ∀ p q, p*q ≤ 0 → extra G R p q = model G R p q := by
    intro p q h
    simp [extra,max_eq_right h]
  have hb : bench (extra G R) = bench (model G R) := by
    funext z
    rw [bench,bench,ha _ _ (by nlinarith [sq_nonneg (slope z)])]
  have ht := (standard G R).weakOrbit
  rw [← hb] at ht
  have hd : model G R 1 1 < extra G R 1 1 := by
    rw [extra]
    exact lt_add_of_pos_right _ (by norm_num; positivity)
  refine ⟨?_,ha,ht,hd,?_⟩
  · intro p q k hk
    rw [extra,extra,(standard G R).boost p q k hk,show k*p*(q/k)=p*q by field_simp]
  · intro h
    have hf : extra G R 1 (-1) = 0 := by
      rw [ha _ _ (by norm_num),(standard G R).flatSphere]
    exact hd.ne ((show Standard G R (extra G R) from ⟨h,hf,ht⟩).unique 1 1).symm

end SymmetryOrder.Rate
