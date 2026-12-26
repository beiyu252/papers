import SymmetryOrder.Rate.Width
import SymmetryOrder.Rate.Envelope

noncomputable section

open Set Real
open scoped ENNReal

namespace SymmetryOrder.Rate.Ripple

/-!
# A geometric sufficient test for a least sweep on a round sky

The width hypothesis concerns an area on each sweep. It can be
verified directly on the exhibited class, in both the expanding
and the static case. There is no hypothesis on a mass inequality.
-/

variable {W : Type*} {M : ℝ}

def admissible (u : W → ℝ → ℝ) (w : W) :=
  (∀ v, u v 0 = 0 ∧ u v π = 0 ∧ ∃ x ∈ Icc (0:ℝ) π, 1 ≤ u v x) ∧
  ∀ x ∈ Icc (0:ℝ) π, u w x = sin x^2

theorem select (h : 0 < M) (u : W → ℝ → ℝ) (w : W) (a : admissible u w) :
    Directions.low (fun v x => M*(√(u v x))^3) (Icc 0 π) = ENNReal.ofReal (2*M) := by
  apply le_antisymm
  · refine (iInf_le _ w).trans_eq ?_
    refine Eq.trans ?_ (round_profile h.le)
    apply eVariationOn.eq_of_eqOn
    intro x hx
    dsimp only
    rw [a.2 x hx,sqrt_sq (sin_nonneg_of_mem_Icc hx)]
  refine le_iInf fun v => ?_
  obtain ⟨e,g,x,hx,hb⟩ := a.1 v
  refine le_trans ?_ (trip (m := fun x => M*(√(u v x))^3) hx (by simp [e]) (by simp [g]))
  have h₁ : 1 ≤ √(u v x) := by simpa using sqrt_le_sqrt hb
  have h₂ : 1 ≤ √(u v x)^3 := one_le_pow₀ h₁
  apply ENNReal.ofReal_le_ofReal
  exact mul_le_mul_of_nonneg_left (le_mul_of_one_le_right h.le h₂) (by norm_num)

def family := {w : ℝ // w = 0 ∨ 64 ≤ w}

def origin : family := ⟨0,Or.inl rfl⟩

theorem crossing : admissible (fun w : family => areaRatio w.val) origin := by
  refine ⟨fun w => ?_,round⟩
  have hx : π/2 ∈ Icc (0:ℝ) π := ⟨by positivity,by linarith [pi_pos]⟩
  refine ⟨(endpoints _).1,(endpoints _).2,π/2,hx,?_⟩
  dsimp only
  rcases w.property with e|h
  · rw [e,round _ hx,sin_pi_div_two]
    norm_num
  · linarith [lower h]

theorem unbounded (h : 0 < M) (K : ℝ) :
    ∃ w : family, ENNReal.ofReal K < budget M w.val := by
  let w := max 64 (32*(|K|+1)/(2*M))
  have hl : 64 ≤ w := le_max_left _ _
  have hr : 32*(|K|+1) ≤ w*(2*M) := (div_le_iff₀ (by positivity)).mp (le_max_right _ _)
  have p : 0 < 2*M*(w/32) := by nlinarith
  refine ⟨⟨w,Or.inr hl⟩,lt_of_lt_of_le ?_ (large h hl)⟩
  apply (ENNReal.ofReal_lt_ofReal_iff p).mpr
  linarith [le_abs_self K]

variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D} {z G a : ℝ}

/-- The round value M is fixed by the equatorial readout. -/
theorem result (L : Link P Q U) (hp : 0 < reference Q z)
    (hg : 0 < G) (ha : 0 < a) (v : ℝ) :
    let M := a*(1+v^2)/(2*G)
    let E := Directions.low (fun w : family => mass M w.val) (Icc 0 π)
    E = ENNReal.ofReal (wholeRead G a (reference Q z) (U.even v)) ∧
    E = ENNReal.ofReal (a*(1+v^2)/G) ∧
    (∀ K : ℝ, ∃ w : family, ENNReal.ofReal K < budget M w.val) := by
  intro m e
  have hm : 0 < m := by unfold m; positivity
  have he : e = ENNReal.ofReal (2*m) := select hm _ _ crossing
  have hs : reference Q z / U.even v = 1+v^2 := by
    have u := (L.decode hp v).2.2
    unfold squared at u
    linarith
  rw [he]
  refine ⟨congrArg ENNReal.ofReal ?_,congrArg ENNReal.ofReal ?_,unbounded hm⟩
  · unfold m wholeRead
    have h₀ := (L.decode hp v).1
    rw [div_eq_iff h₀.ne'] at hs
    rw [hs]
    field_simp
  · unfold m
    ring

end SymmetryOrder.Rate.Ripple
