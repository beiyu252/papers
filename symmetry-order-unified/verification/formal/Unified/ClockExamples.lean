import Unified.FiniteCosmos

/-! Logical boundaries of the single-step theorem. Transpose forbids a
unitary conclusion. The noisy step tests the order of the quantifiers in
the calibration condition. -/
noncomputable section
namespace Unified.Prehistory
open Set Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (Spectrum)
open scoped Matrix.Norms.Operator ComplexOrder

abbrev BitMat := Mat (Fin 2)

def flipStep : BitMat →L[ℂ] BitMat :=
  (Matrix.transposeLinearEquiv _ _ ℂ ℂ).toLinearMap.toContinuousLinearMap

theorem transpose_law : Isospectral flipStep ∧
    ¬ ∃ U : BitMat, Uᴴ*U=1 ∧ ∀ X, flipStep X = rot U X := by
  have legal : MapsTo flipStep (states _) (states _) := by
    intro X hx
    exact ⟨hx.1.transpose,by change Xᵀ.trace.re = 1; rw [trace_transpose,hx.2]⟩
  have rev : Function.LeftInverse flipStep flipStep := fun X => Matrix.transpose_transpose X
  refine ⟨reverse_spectrum legal legal rev rev,?_⟩
  rintro ⟨U,unit,eq⟩
  have mul (X Y : BitMat) : (X*Y)ᵀ = Xᵀ * Yᵀ := by
    change flipStep (X*Y) = flipStep X * flipStep Y
    rw [eq,eq,eq,rot_prod unit]
  have bad := congrArg (fun M : BitMat => M 0 0)
    (mul (Matrix.single 0 1 1) (Matrix.single 1 0 1))
  norm_num [Matrix.single,Matrix.mul_apply,Fin.sum_univ_two] at bad

def noise : BitMat →L[ℂ] BitMat :=
  ((2 : ℂ)⁻¹ • (1 : BitMat →L[ℂ] BitMat)) +
    (4 : ℂ)⁻¹ • ((Matrix.traceLinearMap (Fin 2) ℂ ℂ).toContinuousLinearMap.smulRight (1 : BitMat))

theorem noise_apply (X : BitMat) :
    noise X = (2:ℂ)⁻¹ • X + (4:ℂ)⁻¹ • (X.trace • (1 : BitMat)) := rfl

theorem noise_trace (X : BitMat) : (noise X).trace = X.trace := by
  rw [noise_apply,trace_add,trace_smul,trace_smul,trace_smul,trace_one]
  simp only [Fintype.card_fin,Nat.cast_ofNat,smul_eq_mul]
  ring

theorem noise_injective : Function.Injective noise := by
  intro X Y eq
  have h := congrArg Matrix.trace eq
  rw [noise_trace,noise_trace] at h
  rw [noise_apply,noise_apply,h] at eq
  exact smul_right_injective BitMat (by norm_num : (2:ℂ)⁻¹ ≠ 0) (add_right_cancel eq)

theorem noise_legal : MapsTo noise (states _) (states _) := by
  intro X hx
  have tr : X.trace = 1 :=
    Complex.ext hx.2 (Complex.nonneg_iff.mp hx.1.trace_nonneg).2.symm
  refine ⟨?_,by rw [noise_trace,hx.2]⟩
  rw [noise_apply,tr,one_smul,
    show (2:ℂ)⁻¹ = ((2:ℝ)⁻¹ : ℝ) by simp,
    show (4:ℂ)⁻¹ = ((4:ℝ)⁻¹ : ℝ) by simp]
  have h := (hx.1.smul (by norm_num : (0:ℝ) ≤ 2⁻¹)).add
    (Matrix.PosSemidef.one.smul (by norm_num : (0:ℝ) ≤ 4⁻¹))
  exact h

theorem noise_unit : noise 1 = 1 := by
  rw [noise_apply,trace_one,smul_smul,← add_smul]
  norm_num

def a0 : Fin 2 → ℝ := ![1,0]
def a1 : Fin 2 → ℝ := ![3/4,1/4]

theorem noise_response :
    let X := SymmetryOrder.Kraus.diag a0
    Spectrum X a0 ∧ Spectrum (noise X) a1 ∧ gain a0 (1/2) = 1/3 ∧ gain a1 (1/2) = 1/15 := by
  have e : noise (SymmetryOrder.Kraus.diag a0) = SymmetryOrder.Kraus.diag a1 := by
    rw [noise_apply]
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [SymmetryOrder.Kraus.diag,a0,a1,trace_diagonal,Fin.sum_univ_two]
  dsimp only
  rw [e]
  refine ⟨SymmetryOrder.Kraus.spectrum_diagonal ⟨?_,?_⟩,
    SymmetryOrder.Kraus.spectrum_diagonal ⟨?_,?_⟩,?_,?_⟩
  · intro i; fin_cases i <;> norm_num [a0]
  · norm_num [a0,Fin.sum_univ_two]
  · intro i; fin_cases i <;> norm_num [a1]
  · norm_num [a1,Fin.sum_univ_two]
  · norm_num [gain,atom,a0,weight,Fin.sum_univ_two]
  · norm_num [gain,atom,a1,weight,Fin.sum_univ_two]

theorem finite_horizon {I : Type} [Fintype I] [DecidableEq I]
    {F : Mat I →L[ℂ] Mat I} (inj : Function.Injective F)
    (step : MapsTo F (states I) (states I)) (n : ℕ) :
    ∃ b : Module.Basis (Fin (Fintype.card I ^ 2)) ℂ (Mat I),
      ∀ i (m : ℕ), m ≤ n → b i ∈ (F^m) '' states I := by
  have onto : Function.Surjective F :=
    (LinearMap.injective_iff_surjective (f := F.toLinearMap)).mp inj
  have full : Submodule.span ℂ ((F^n) '' states I) = ⊤ := by
    rw [Submodule.span_image,state_span,Submodule.map_top,LinearMap.range_eq_top,
      ContinuousLinearMap.coe_pow]
    exact onto.iterate _
  obtain ⟨b,hb⟩ := extract_basis full
  refine ⟨b,fun i m le => ?_⟩
  obtain ⟨x,hx,e⟩ := hb i
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le le
  rw [pow_add,ContinuousLinearMap.mul_apply] at e
  exact ⟨_,steps step d hx,e⟩

theorem changing_panel :
    (∀ n : ℕ, ∃ b : Module.Basis (Fin (Fintype.card (Fin 2) ^ 2)) ℂ BitMat,
      ∀ i (m : ℕ), m ≤ n → b i ∈ (noise^m) '' states _) ∧ ¬ FullCore noise := by
  refine ⟨finite_horizon noise_injective noise_legal,?_⟩
  intro h
  obtain ⟨a,b,h0,h1⟩ := noise_response
  obtain ⟨σ,e⟩ := (core_spectrum noise_legal).mp h a b
  have c := perm_gain a1 σ (1/2)
  rw [e,h0,h1] at c
  norm_num at c

end Unified.Prehistory
