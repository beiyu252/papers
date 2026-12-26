import SymmetryOrder.Quantum.Boundary

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # A dual lower witness at the maximally mixed input -/

open Probe
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

lemma traceUnit_state {X : Mat ι} (h : State X) : traceUnit X := by
  obtain ⟨x,hx,V,hv,_,he⟩ := spectral h
  change X = rotate V (diag x) at he
  have hh : Xᴴ * X = rotate V (diag fun i => x i*x i) := by
    rw [show Xᴴ = X from h.1.1,he,rotate_mul hv,diag_mul]
  rw [traceUnit_iff_singular hv hh (fun i => mul_self_nonneg _)]
  simp only [Real.sqrt_mul_self (hx.1 _),hx.2,le_refl]

omit [Fintype ι] [DecidableEq ι] in
lemma amplify_one (E : Mat ι → Mat ι) (X : Mat ι) :
    amplify E (extend (Fin 1) X) = extend (Fin 1) (E X) := by
  have he : block (extend (Fin 1) X) 0 0 = X := by
    ext i j
    simp [block,extend_apply]
  ext ⟨i,a⟩ ⟨j,b⟩
  fin_cases a
  fin_cases b
  simp [amplify,he,extend_apply]

lemma mixed_extend : extend (Fin 1) (mixed ι) = mixed (ι × Fin 1) := by
  ext ⟨i,a⟩ ⟨j,b⟩
  fin_cases a
  fin_cases b
  by_cases h : i = j <;> simp [extend_apply,mixed,h]

lemma diamond_mixed [Nonempty ι] {E : Mat ι → Mat ι} (he : CPTP E) {U : Mat ι}
    (hu : Uᴴ*U = 1) {Y : Mat ι} (hy : test Y) :
    ‖trace (Y*(E (mixed ι) - mixed ι))‖ ≤ diamond E (rotate U) := by
  obtain ⟨K,tp,rfl⟩ := representation he
  have hx : traceUnit (extend (Fin 1) (mixed ι)) := by
    rw [mixed_extend]
    exact traceUnit_state mixed_spectrum.state
  have hy' := (test_iff _).mpr (extend_bound (Fin 1) zero_le_one ((test_iff _).mp hy))
  have ht := diamond_witness tp hu hx hy'
  rw [amplify_one,amplify_one,rotate_mixed hu,← extend_sub,extend_mul] at ht
  simpa only [extend,Matrix.kronecker,trace_kronecker,trace_one,Fintype.card_fin,
    Nat.cast_one,mul_one] using ht

namespace Qubit

lemma displacement (a b : ℝ) :
    (form a b - u)ᴴ = form a b - u ∧
    (form a b - u) * (form a b - u) = ((a^2+b^2:ℝ):ℂ) • (1 : M) := by
  rw [u_form]
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [form,Matrix.mul_apply,Fin.sum_univ_two] <;> ring

theorem diamond_displacement {E : M → M} (he : CPTP E) {U : M} (hu : Uᴴ*U = 1)
    {a b z : ℝ} (hz : 0 < z) (hs : a^2+b^2 = z^2) (hd : E u = form a b) :
    2*z ≤ diamond E (rotate U) := by
  let D := form a b - u
  let Y := (z:ℂ)⁻¹ • D
  have h1 : Dᴴ = D := (displacement a b).1
  have h2 : D*D = (z:ℂ)^2 • (1 : M) := by
    rw [show D = _ from rfl,(displacement a b).2,hs,Complex.ofReal_pow]
  have hn : (z:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hz.ne'
  have h3 : Y * D = (z:ℂ) • (1 : M) := by
    rw [show Y = _ from rfl,Matrix.smul_mul,h2,smul_smul,pow_two,inv_mul_cancel_left₀ hn]
  have h4 : Yᴴ*Y = 1 := by
    have hh : Yᴴ = Y := by
      unfold Y
      rw [conjTranspose_smul,h1,Complex.star_def,map_inv₀,Complex.conj_ofReal]
    rw [hh,show Y*Y = Y*((z:ℂ)⁻¹ • D) from rfl,Matrix.mul_smul,h3,smul_smul,
      inv_mul_cancel₀ hn,one_smul]
  have h5 := diamond_mixed he hu ((test_iff Y).mpr (bound_unit h4))
  rw [hd] at h5
  change ‖trace (Y*D)‖ ≤ _ at h5
  rw [h3,trace_smul,trace_one,smul_eq_mul,Fintype.card_fin,norm_mul,Complex.norm_real,
    Real.norm_eq_abs,abs_of_pos hz] at h5
  norm_num at h5
  linarith

end Qubit

end Kraus

end SymmetryOrder

end
