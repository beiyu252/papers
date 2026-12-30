import Unified.Family
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! Concrete two-level test in §3.1, including the average, spectra,
the two variational readouts and the entropy split. -/
noncomputable section
namespace Unified.Qubit
open Matrix SymmetryOrderLaw Finset
open SymmetryOrder.Kraus (Spectrum spectrum_diagonal)
open scoped ComplexOrder

abbrev Two := Fin 2
abbrev Q := Mat Two

def pureSpectrum : Two → ℝ := ![1,0]
def populations (x y : ℝ) : Two → ℝ := ![x^2,y^2]
def basis (x y : ℝ) : Q := !![(x:ℂ), -y; y, x]
def pure (x y : ℝ) : Q := !![(x:ℂ)^2, x*(y:ℂ); x*(y:ℂ), (y:ℂ)^2]
def dephased (x y : ℝ) : Q := SymmetryOrder.Kraus.diag (populations x y)
def phase : Q := !![(1:ℂ), 0; 0, -1]
def action : Bool → Q := fun b => if b then phase else 1

set_option maxHeartbeats 1200000 in
theorem pure_spectrum {x y : ℝ} (h : x^2+y^2=1) :
    Spectrum (pure x y) pureSpectrum := by
  have he : (x:ℂ)^2 + (y:ℂ)^2 = 1 := by exact_mod_cast h
  have l : (basis x y)ᴴ * basis x y = 1 := by
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [basis,Matrix.mul_apply, Fin.sum_univ_two]
    all_goals first | linear_combination he | ring
  have r : basis x y * (basis x y)ᴴ = 1 := by
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [basis,Matrix.mul_apply, Fin.sum_univ_two]
    all_goals first | linear_combination he | ring
  refine ⟨⟨?_,?_⟩,basis x y,l,r,?_⟩
  · intro i
    fin_cases i <;> norm_num [pureSpectrum]
  · simp [pureSpectrum, Fin.sum_univ_two]
  · apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply,Fin.sum_univ_two] <;>
      simp [pure,basis,SymmetryOrder.Kraus.diag,pureSpectrum]
    all_goals ring

theorem dephased_spectrum {x y : ℝ} (h : x^2+y^2=1) :
    Spectrum (dephased x y) (populations x y) := by
  apply SymmetryOrder.Kraus.spectrum_diagonal
  constructor
  · intro i
    fin_cases i <;> simp [populations] <;> positivity
  · simpa [Fin.sum_univ_two,populations] using h

set_option maxHeartbeats 1200000 in
theorem average (x y : ℝ) :
    Average (pure x y) (dephased x y) action (fun _ => 1/2) := by
  refine ⟨?_,fun _ => by norm_num,?_,?_,?_⟩
  · intro b
    cases b
    · simp [action]
    · apply Matrix.ext
      intro i j
      fin_cases i <;> fin_cases j <;>
        simp [action,phase,star_eq_conjTranspose,Matrix.mul_apply,Fin.sum_univ_two]
  · norm_num [Fintype.sum_bool]
  · intro b
    cases b
    · simp [action]
    · unfold Commute SemiconjBy
      apply Matrix.ext
      intro i j
      fin_cases i <;> fin_cases j <;>
        simp [action,phase,dephased,SymmetryOrder.Kraus.diag,Matrix.mul_apply,Fin.sum_univ_two]
  · rw [Fintype.sum_bool]
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply,
        Fin.sum_univ_two] <;>
      simp [action,phase,pure,dephased,populations,Matrix.one_apply,SymmetryOrder.Kraus.diag]
    all_goals ring

def h₂ (u : ℝ) := -(u * Real.log u + (1-u)*Real.log (1-u)) / Real.log 2

theorem read_pure : gain pureSpectrum (1/2) = 1/3 ∧ bits pureSpectrum = 1 := by
  constructor
  · norm_num [gain,atom,weight,pureSpectrum,Fin.sum_univ_two,Two]
  · have hl : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
    simp [bits,pureSpectrum,Fin.sum_univ_two,Two,hl]

theorem population_gain {x y : ℝ} (h : x^2+y^2=1) :
    gain (populations x y) (1/2) = (x^2-y^2)^2 / (4-(x^2-y^2)^2) := by
  have e : ∀ z : ℝ, 0 < 2+z →
      atom (1/2) (1/2) ((1+z)/2) = z^2/(4*(2+z)) := by
    intro z hz
    unfold atom
    rw [show (1:ℝ)/2 * ((1+z)/2) + (1-1/2)*(1/2) = (2+z)/4 by ring]
    field_simp
    ring
  have form : ∀ z : ℝ, z = x^2-y^2 →
      gain (populations x y) (1/2) = z^2 / (4-z^2) := by
    intro z hz
    have a : 0 < 2+z := by nlinarith [sq_nonneg x]
    have b : 0 < 2+(-z) := by nlinarith [sq_nonneg y]
    have w : weight Two = 1/2 := by norm_num [Two, weight]
    rw [gain, Fin.sum_univ_two, w,
      show populations x y 0 = (1+z)/2 from (show x^2 = _ by linarith),
      show populations x y 1 = (1+(-z))/2 from (show y^2 = _ by linarith),
      e z a, e (-z) b, show 4-z^2 = (2+z)*(2+(-z)) by ring]
    field_simp
    ring
  exact form _ rfl

theorem population_bits {x y : ℝ} (h : x^2+y^2=1) :
    bits (populations x y) = 1 - h₂ (x^2) := by
  have hl : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  have h₀ : populations x y 0 = x^2 := rfl
  have h₁ : populations x y 1 = 1-x^2 := by
    change y^2 = _
    linarith
  rw [bits, Fin.sum_univ_two,h₀,h₁,h₂]
  change (Real.log (Fintype.card (Fin 2)) + _) / _ = _
  rw [Fintype.card_fin, Nat.cast_ofNat]
  field_simp
  ring


theorem binary_entropy_floor {x : ℝ} (lo : 1/9 ≤ x) (hi : x ≤ 8/9) :
    1/2 < h₂ x := by
  let a := (8-9*x)/7
  let b := (9*x-1)/7
  have ha : 0 ≤ a := by unfold a; linarith
  have hb : 0 ≤ b := by unfold b; linarith
  have hab : a+b=1 := by unfold a b; ring
  have m₁ : (1:ℝ)/9 ∈ Set.Ici (0:ℝ) := by norm_num
  have m₂ : (8:ℝ)/9 ∈ Set.Ici (0:ℝ) := by norm_num
  have c₁ := Real.concaveOn_negMulLog.2 m₁ m₂ ha hb hab
  have c₂ := Real.concaveOn_negMulLog.2 m₂ m₁ ha hb hab
  simp only [smul_eq_mul] at c₁ c₂
  rw [show a*(1/9)+b*(8/9)=x by unfold a b; ring] at c₁
  rw [show a*(8/9)+b*(1/9)=1-x by unfold a b; ring] at c₂
  have bound : Real.negMulLog (1/9) + Real.negMulLog (8/9) ≤
      Real.negMulLog x + Real.negMulLog (1-x) := by
    apply le_trans _ (add_le_add c₁ c₂)
    exact le_of_eq (by linear_combination -(Real.negMulLog (1/9)+Real.negMulLog (8/9))*hab)
  have l : Real.log ((2:ℝ)^19) < Real.log ((9:ℝ)^6) :=
    Real.log_lt_log (by norm_num) (by norm_num)
  rw [Real.log_pow, Real.log_pow] at l
  norm_num only [Nat.cast_ofNat] at l
  have l₈ : Real.log 8 = 3*Real.log 2 := by
    convert Real.log_pow 2 3 using 1; norm_num
  rw [h₂, lt_div_iff₀ (Real.log_pos (by norm_num))]
  simp only [Real.negMulLog_def] at bound
  rw [Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (9:ℝ) ≠ 0),
    Real.log_div (by norm_num : (8:ℝ) ≠ 0) (by norm_num : (9:ℝ) ≠ 0),
    Real.log_one, l₈] at bound
  linarith

/-- At a gain crossing, the order in bits is strictly larger than half.
This is an analytic separation, independent of graph resolution. -/
theorem distinct_crossings {z : ℝ}
    (cross : z^2 / (4-z^2) = 1/3 - z^2 / (4-z^2)) :
    1/2 < h₂ ((1+z)/2) := by
  have e : z^2 / (4-z^2) = 1/6 := by linarith
  have den : 4-z^2 ≠ 0 := by
    intro h
    rw [h, div_zero] at e
    norm_num at e
  rw [div_eq_iff den] at e
  apply binary_entropy_floor
  · nlinarith [sq_nonneg (z+7/9)]
  · nlinarith [sq_nonneg (z-7/9)]


theorem rotation_coordinates (θ : ℝ) :
    Real.cos (θ/2)^2 + Real.sin (θ/2)^2 = 1 ∧
    Real.cos (θ/2)^2 - Real.sin (θ/2)^2 = Real.cos θ := by
  refine ⟨Real.cos_sq_add_sin_sq _, ?_⟩
  rw [pow_two,pow_two,← Real.cos_add,add_halves]

theorem pure_state {x y : ℝ} (h : x^2+y^2=1) : State (pure x y) := by
  have a := (pure_spectrum h).state
  exact ⟨a.1, by rw [a.2,Complex.one_re]⟩

theorem dephased_state {x y : ℝ} (h : x^2+y^2=1) : State (dephased x y) := by
  have b := (dephased_spectrum h).state
  exact ⟨b.1, by rw [b.2,Complex.one_re]⟩

/-- Equation (8) evaluated at the actual optima with the phase restriction. -/
theorem rotation_gain {x y : ℝ} (h : x^2+y^2=1) :
    let z := x^2-y^2
    let s := z^2 / (4-z^2)
    IsGreatest {w : ℝ | ∃ Y : Q, Y.IsHermitian ∧ (∀ i, Commute Y (action i)) ∧
      value (pure x y) (1/2) Y = w} s ∧
    IsLeast (residuals (pure x y) action (1/2)) (1/3-s) := by
  have ht : (1/2:ℝ) ∈ Set.Ioo (0:ℝ) 1 := by norm_num
  have a := pure_state h
  have b := dephased_state h
  have ep : gain a.1.isHermitian.eigenvalues (1/2) = 1/3 :=
    (first_paper a).trans ((gain_stat (pure_spectrum h)).symm.trans read_pure.1)
  have eq := (first_paper b).trans
    ((gain_stat (dephased_spectrum h)).symm.trans (population_gain h))
  have m := (restricted_optimum (average x y) a b ht).1
  have n := minimax_order (average x y) a b ht
  rw [eq] at m
  rw [ep,eq] at n
  exact ⟨m,n⟩

theorem rotation_entropy {x y : ℝ} (h : x^2+y^2=1) :
    let a := (pure_state h).1.isHermitian
    let b := (dephased_state h).1.isHermitian
    let z := x^2-y^2
    symmetricInfo b = 1-h₂ ((1+z)/2) ∧ orderedInfo a b = h₂ ((1+z)/2) := by
  have ea : deficit (pure_state h).1.isHermitian.eigenvalues = 1 :=
    (spectrum_deficit (pure_state h) (pure_spectrum h)).trans
      ((bits_deficit _).symm.trans read_pure.2)
  have eb : symmetricInfo (dephased_state h).1.isHermitian = 1-h₂ (x^2) :=
    (spectrum_deficit (dephased_state h) (dephased_spectrum h)).trans
      ((bits_deficit _).symm.trans (population_bits h))
  have e := twirl_sum (pure_state h).1.isHermitian (dephased_state h).1.isHermitian
    (average x y).matching
  rw [ea,eb] at e
  dsimp only
  rw [show (1+(x^2-y^2))/2 = x^2 by linarith]
  exact ⟨eb,by linarith⟩

end Unified.Qubit
