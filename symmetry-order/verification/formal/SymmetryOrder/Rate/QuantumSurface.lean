import SymmetryOrder.Rate.Polarization
import SymmetryOrder.Rate.Moment
import SymmetryOrder.Rate.Inversion

noncomputable section

open Filter
open scoped Topology

namespace SymmetryOrder.Rate

/-!
# A contrast-weighted quantum response at a classical area

There is no product of the two rate operators here. The limit applies
to a pair of generally noncommuting rates. The additional polarization
postulate and the classical area calibration are explicit.
-/

variable {A B C E : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    [Module ℝ A] [Module ℝ B] [Module ℝ C] [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] {P : Experiment A} {Q : Experiment B} {U : Experiment C}
    {Z : Representation U E} {X Y : C →ₗ[ℝ] C} {G R z : ℝ} {F : ℝ → ℝ → ℝ}

def probe (G R i : ℝ) (U : Experiment C) (X Y : C →ₗ[ℝ] C) (l : ℝ) :=
  R/(2*G)*(1+(sample U X l-sample U Y l)/i)

theorem operator_limit (L : Link P Q U) (hp : 0 < reference Q z)
    (T : Lift Z X) (W : Lift Z Y) (h : Standard G R F) (K : Extension Z.d F) :
    Tendsto (probe G R (reference Q z) U X Y) (𝓝[≠] 0)
      (𝓝 (K.evaluate (T.op Z.d + W.op Z.d) (T.op Z.d - W.op Z.d))) := by
  have he := L.transport z
  have hd : 0 < ‖Z.d‖^2 := by rw [he,Z.size] at hp; linarith
  rw [K.on_normals h]
  have eq : (‖T.op Z.d‖^2-‖W.op Z.d‖^2)/‖Z.d‖^2 =
      (T.moment-W.moment)/reference Q z := by
    rw [he,Z.size,Lift.moment,Lift.moment]
    field_simp
  rw [eq]
  exact tendsto_const_nhds.mul (tendsto_const_nhds.add
    ((T.limit.sub W.limit).div_const _))

theorem confidence (L : Link P Q U) (hp : 0 < reference Q z)
    (T : Lift Z X) (W : Lift Z Y) {l : ℝ} (hl : l ≠ 0)
    (hg : 0 < G) (hr : 0 < R) (h : Standard G R F) (K : Extension Z.d F) :
    let m := K.evaluate (T.op Z.d + W.op Z.d) (T.op Z.d - W.op Z.d)
    let q := probe G R (reference Q z) U X Y l
    let b := R/(2*G)*l^2/reference Q z
    q-b*‖W.op‖^2*sample U Y l ≤ m ∧ m ≤ q+b*‖T.op‖^2*sample U X l := by
  have ht := T.sandwich hl
  have hw := W.sandwich hl
  have ht₁ := (div_le_iff₀ (by positivity : 0 < 1+l^2*‖T.op‖^2)).mp ht.1
  have hw₁ := (div_le_iff₀ (by positivity : 0 < 1+l^2*‖W.op‖^2)).mp hw.1
  have he := L.transport z
  have hd : 0 < ‖Z.d‖^2 := by rw [he,Z.size] at hp; linarith
  have eq : (‖T.op Z.d‖^2-‖W.op Z.d‖^2)/‖Z.d‖^2 =
      (T.moment-W.moment)/reference Q z := by
    rw [he,Z.size,Lift.moment,Lift.moment]
    field_simp
  dsimp only
  rw [K.on_normals h,eq,probe]
  have h₀ : 0 ≤ R/(2*G)/reference Q z := by positivity
  have e₁ := mul_le_mul_of_nonneg_left ht₁ h₀
  have e₂ := mul_le_mul_of_nonneg_left hw₁ h₀
  have e₃ := mul_le_mul_of_nonneg_left ht.2 h₀
  have e₄ := mul_le_mul_of_nonneg_left hw.2 h₀
  simp only [div_eq_mul_inv] at e₁ e₂ e₃ e₄ ⊢
  constructor <;> linarith only [e₁,e₂,e₃,e₄]

end SymmetryOrder.Rate
