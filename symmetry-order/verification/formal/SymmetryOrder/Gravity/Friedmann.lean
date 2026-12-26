import SymmetryOrder.Gravity.WorldReadings

noncomputable section

open Real
open scoped ENNReal

namespace SymmetryOrder.Radial.Friedmann

/-!
# Closed Friedmann examples for the size question

The two equations below are the time and pressure components in
conformal time for k = +1 and Λ = 0. The metric-to-component computation
is independently checked in review_checks.py. Only the intrinsic
geometry of a round slice is shared with the static example.
-/

def vol (a : ℝ) := 2*π^2*a^3
def S (a s : ℝ) := ENNReal.ofReal (vol a*(phi (s^2*(1/a^2))/s^3))
def O (a s : ℝ) := ENNReal.ofReal (vol a*(phi (s^2*0)/s^3))

variable {a G L s : ℝ}

theorem logs (ha : 0 < a) :
    logIntegral (S a) = ENNReal.ofReal (π^3/√2) ∧ logIntegral (O a) = 0 := by
  let W : Closed.World := ⟨a,1,1/4,ha,by norm_num,by norm_num,le_rfl⟩
  have hs : S a = W.S := by funext x; rw [Closed.World.S,W.volume_value]; rfl
  have ho : O a = W.O := by funext x; rw [Closed.World.O,W.volume_value]; rfl
  rw [hs,ho]
  exact W.logs

theorem spectrum (ha : 0 < a) (hs : 0 < s) :
    S a s = ENNReal.ofReal (2*π^2*a^3*s/(a^4+s^4)) ∧ O a s = 0 := by
  refine ⟨?_,by simp [O,phi]⟩
  unfold S vol phi
  congr 1
  field_simp

theorem distinguish (hs : 0 < s) :
    S s s = ENNReal.ofReal (π^2) ∧ S (2*s) s = ENNReal.ofReal (16*π^2/17) ∧
    S (2*s) s < S s s := by
  have he : S s s = ENNReal.ofReal (π^2) := by
    rw [(spectrum hs hs).1]
    congr 1
    field_simp
    ring
  have hd : S (2*s) s = ENNReal.ofReal (16*π^2/17) := by
    rw [(spectrum (show 0 < 2*s by positivity) hs).1]
    congr 1
    field_simp
    ring
  refine ⟨he,hd,?_⟩
  rw [he,hd]
  apply (ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr
  nlinarith [sq_pos_of_pos Real.pi_pos]

def dust (L η : ℝ) := L*(1-cos η)/2
def dustV (L η : ℝ) := L*sin η/2
def light (L η : ℝ) := L*sin η
def lightV (L η : ℝ) := L*cos η

def rhoD (G L a : ℝ) := 3*L/(8*π*G*a^3)
def rhoR (G L a : ℝ) := 3*L^2/(8*π*G*a^4)
def matter (a ρ : ℝ) := vol a * ρ

def equations (G a v w ρ p : ℝ) :=
  3*(v^2+a^2) = 8*π*G*ρ*a^4 ∧ v^2-2*a*w-a^2 = 8*π*G*p*a^4

theorem dust_solution (hg : 0 < G) (η : ℝ) (h : 0 < dust L η) :
    let a := dust L η
    HasDerivAt (dust L) (dustV L η) η ∧ HasDerivAt (dustV L) (L*cos η/2) η ∧
    equations G a (dustV L η) (L*cos η/2) (rhoD G L a) 0 ∧
    matter a (rhoD G L a) = 3*π*L/(4*G) := by
  refine ⟨?_,?_,⟨?_,?_⟩,?_⟩ <;> dsimp only
  · exact ((((Real.hasDerivAt_cos η).const_sub 1).const_mul L).div_const 2).congr_deriv
      (by simp [dustV])
  · exact ((Real.hasDerivAt_sin η).const_mul L).div_const 2
  · unfold rhoD
    field_simp
    unfold dustV dust
    linear_combination L^2/4 * Real.sin_sq_add_cos_sq η
  · rw [mul_zero,zero_mul]
    unfold dustV dust
    linear_combination L^2/4 * Real.sin_sq_add_cos_sq η
  · unfold matter vol rhoD
    field_simp
    ring

theorem radiation_solution (hg : 0 < G) (η : ℝ) (h : 0 < light L η) :
    let a := light L η
    let ρ := rhoR G L a
    HasDerivAt (light L) (lightV L η) η ∧ HasDerivAt (lightV L) (-a) η ∧
    equations G a (lightV L η) (-a) ρ (ρ/3) ∧
    matter a ρ = 3*π*L^2/(4*G*a) := by
  refine ⟨?_,?_,⟨?_,?_⟩,?_⟩ <;> dsimp only
  · exact (Real.hasDerivAt_sin η).const_mul L
  · exact ((Real.hasDerivAt_cos η).const_mul L).congr_deriv (by simp [light])
  · unfold rhoR
    field_simp
    unfold lightV light
    linear_combination L^2 * Real.sin_sq_add_cos_sq η
  · unfold rhoR
    field_simp
    unfold lightV light
    linear_combination L^2 * Real.sin_sq_add_cos_sq η
  · unfold matter vol rhoR
    field_simp
    ring

/-- On either branch the time equation identifies this geometrical
expression with proper matter energy. The pressure equation gives its
derivative without assuming a work law. -/
def reduced (G a v : ℝ) := 3*π*(v^2+a^2)/(4*G*a)

theorem work (hg : 0 < G) {x w ρ p : ℝ} {f v : ℝ → ℝ}
    (ha : 0 < f x) (hf : HasDerivAt f (v x) x) (hv : HasDerivAt v w x)
    (h : equations G (f x) (v x) w ρ p) :
    matter (f x) ρ = reduced G (f x) (v x) ∧
    HasDerivAt (fun y => vol (f y)) (6*π^2*f x^2*v x) x ∧
    HasDerivAt (fun y => reduced G (f y) (v y)) (-p*(6*π^2*f x^2*v x)) x := by
  refine ⟨?_,?_,?_⟩
  · unfold matter vol reduced
    field_simp
    linear_combination -h.1
  · exact ((hf.pow 3).const_mul (2*π^2)).congr_deriv (by norm_num; ring)
  · refine (((((hv.pow 2).add (hf.pow 2)).const_mul (3*π)).div
      (hf.const_mul (4*G)) (by positivity))).congr_deriv ?_
    norm_num
    field_simp
    linear_combination -3 * v x * h.2

def mass (G a v χ : ℝ) := (a*sin χ)/(2*G) *
  (1-(-(v*sin χ)^2+(a*cos χ)^2)/a^2)

theorem quasi_local (hg : 0 < G) (ha : 0 < a) {v w ρ p : ℝ}
    (h : equations G a v w ρ p) (χ : ℝ) :
    mass G a v χ = 4*π*ρ*(a*sin χ)^3/3 := by
  unfold mass
  rw [mul_pow a (cos χ),Real.cos_sq']
  field_simp
  linear_combination sin χ^3 * h.1

/-- Same positive radius and hence identical intrinsic spectra.
Both solutions are expanding there, with unequal matter energies and
unequal quasi-local masses at the same comoving angle. -/
theorem same_radius (hg : 0 < G) (hl : 0 < L) :
    let x := π/2
    let y := π/6
    let a := dust L x
    let b := light L y
    a = b ∧ 0 < a ∧ 0 < dustV L x ∧ 0 < lightV L y ∧
    S a = S b ∧ O a = O b ∧
    matter b (rhoR G L b) = 2 * matter a (rhoD G L a) ∧
    0 < matter a (rhoD G L a) ∧
    mass G b (lightV L y) (π/2) = 2 * mass G a (dustV L x) (π/2) ∧
    0 < mass G a (dustV L x) (π/2) := by
  have ha : dust L (π/2) = L/2 := by simp [dust]
  have hb : light L (π/6) = L/2 := by simp [light]; ring
  have hd := dust_solution hg (π/2) (show 0 < dust L (π/2) by rw [ha]; positivity)
  have hr := radiation_solution hg (π/6) (show 0 < light L (π/6) by rw [hb]; positivity)
  have md := quasi_local hg (by rw [ha]; positivity) hd.2.2.1 (π/2)
  have mr := quasi_local hg (by rw [hb]; positivity) hr.2.2.1 (π/2)
  dsimp only
  rw [hd.2.2.2,hr.2.2.2,md,mr,ha,hb,Real.sin_pi_div_two]
  refine ⟨rfl,by positivity,?_,?_,rfl,rfl,?_,by positivity,?_,?_⟩
  · rw [dustV,Real.sin_pi_div_two]; positivity
  · rw [lightV,Real.cos_pi_div_six]; positivity
  · field_simp
  · unfold rhoR rhoD
    field_simp
  · unfold rhoD
    positivity

/-- An explicit failure of reconstruction even with a and the two
complete spectra as arguments. The target is proper matter energy. -/
theorem no_matter_rule (hg : 0 < G) (hl : 0 < L) :
    ¬ ∃ F : ℝ → (ℝ → ℝ≥0∞) → (ℝ → ℝ≥0∞) → ℝ,
      (∀ x, 0 < dust L x → 0 < dustV L x →
        F (dust L x) (S (dust L x)) (O (dust L x)) =
          matter (dust L x) (rhoD G L (dust L x))) ∧
      (∀ y, 0 < light L y → 0 < lightV L y →
        F (light L y) (S (light L y)) (O (light L y)) =
          matter (light L y) (rhoR G L (light L y))) := by
  rintro ⟨F,hD,hR⟩
  obtain ⟨hab,ha,hd,hr,_,_,he,hp,_⟩ := same_radius hg hl
  have d := hD _ ha hd
  have r := hR (π/6) (hab ▸ ha) hr
  rw [he,← hab,d] at r
  linarith

end SymmetryOrder.Radial.Friedmann

end
