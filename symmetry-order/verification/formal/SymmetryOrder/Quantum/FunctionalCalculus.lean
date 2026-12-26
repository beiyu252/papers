import SymmetryOrder.Quantum.Phase

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Spectral calculus for the signal and transport under arbitrary unitaries -/

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def signalAt (c : ℝ) (X Y : Mat ι) :=
  ∃ (x : ι → ℝ) (V : Mat ι), Vᴴ*V = 1 ∧ X = rotate V (diag x) ∧
    Y = rotate V (diag (fun i => Levels.response c (x i)))

lemma signal_hs_eq {X Y : Mat ι} {c : ℝ} (hc : 0 ≤ c) (h : signalAt c X Y) :
    size Y = detector c X := by
  obtain ⟨x,V,hv,rfl,rfl⟩ := h
  exact signal_hs hc hv _

lemma diagonal_intertwine {x y : ι → ℝ} {A : Mat ι} (h : diag x * A = A * diag y)
    (f : ℝ → ℝ) : diag (f ∘ x)*A = A*diag (f ∘ y) := by
  ext i j
  have he := congrArg (fun B : Mat ι => B i j) h
  simp only [diag,Matrix.diagonal_mul,Matrix.mul_diagonal,Function.comp_apply] at he ⊢
  by_cases ha : A i j = 0
  · rw [ha,mul_zero,zero_mul]
  rw [mul_comm (A i j)] at he
  rw [Complex.ofReal_injective (mul_right_cancel₀ ha he),mul_comm]

lemma rotate_function {x y : ι → ℝ} {V W : Mat ι} (hv : Vᴴ*V = 1) (hw : Wᴴ*W = 1)
    (h : rotate V (diag x) = rotate W (diag y)) (f : ℝ → ℝ) :
    rotate V (diag (f ∘ x)) = rotate W (diag (f ∘ y)) := by
  have he : diag x * (Vᴴ * W) = Vᴴ * W * diag y := by
    have he' := congrArg (fun X : Mat ι => Vᴴ*X*W) h
    simp only [rotate,Matrix.mul_assoc,hw,Matrix.mul_one] at he'
    rwa [← Matrix.mul_assoc Vᴴ V,hv,Matrix.one_mul,← Matrix.mul_assoc Vᴴ W] at he'
  have h' := diagonal_intertwine he f
  have h'' := congrArg (fun X : Mat ι => V * X * Wᴴ) h'
  have hv' := Matrix.mul_eq_one_comm.mp hv
  have hw' := Matrix.mul_eq_one_comm.mp hw
  simp only [Matrix.mul_assoc,hw',Matrix.mul_one] at h''
  rw [← Matrix.mul_assoc V Vᴴ,hv',Matrix.one_mul] at h''
  simpa only [rotate,Matrix.mul_assoc] using h''

theorem signal_unique (c : ℝ) {X : Mat ι} (hs : State X) : ∃! Y, signalAt c X Y := by
  obtain ⟨x,_,V,hv,_,he⟩ := spectral hs
  change X = rotate V (diag x) at he
  refine ⟨_,⟨x,V,hv,he,rfl⟩,?_⟩
  rintro _ ⟨y,W,hw,he',rfl⟩
  exact rotate_function hw hv (he'.symm.trans he) (Levels.response c)

omit [DecidableEq ι] in
lemma rotate_rotate (U V X : Mat ι) : rotate U (rotate V X) = rotate (U*V) X := by
  simp only [rotate,conjTranspose_mul,Matrix.mul_assoc]

theorem signal_transport {X Y U : Mat ι} {c : ℝ} (hu : Uᴴ*U = 1) (hs : signalAt c X Y) :
    signalAt c (rotate U X) (rotate U Y) ∧ size (rotate U Y) = size Y := by
  refine ⟨?_,size_rotate hu _⟩
  obtain ⟨x,V,hv,rfl,rfl⟩ := hs
  exact ⟨x,U*V,by rw [conjTranspose_mul,← Matrix.mul_assoc,Matrix.mul_assoc Vᴴ Uᴴ U,hu,
    Matrix.mul_one,hv],rotate_rotate _ _ _,rotate_rotate _ _ _⟩

lemma diagonal_signal (c : ℝ) (x : ι → ℝ) :
    signalAt c (diag x) (diag fun i => Levels.response c (x i)) :=
  ⟨x,1,by simp,by simp [rotate],by simp [rotate]⟩

namespace Qubit
open Probe

def level (i : Fin 2) : M := diag (point i)

def readout (a b : ℝ) := diag ![a,b]

lemma level_state (i : Fin 2) : State (level i) :=
  (spectrum_diagonal (point_prob i)).state

lemma level_signal {c : ℝ} (hc : 0 ≤ c) (i : Fin 2) :
    detector c (level i) = 1/(1+c) ∧
    ∃ Y, signalAt c (level i) Y ∧ size (phaseAverage Y) = 1/(1+c) ∧
      size (Y-phaseAverage Y) = 0 := by
  have h : detector c (level i) = 1/(1+c) := by
    rw [detector_project (level_state i) (point_proj i) hc]
    simp [f]
  let y := fun j => Levels.response c (point i j)
  have hs := diagonal_signal c (point i)
  have he : phaseAverage (diag y) = diag y := by
    rw [phase_average,dephase,diag,Matrix.diag_diagonal]
  refine ⟨h,diag y,hs,?_,?_⟩
  · rw [he]
    exact (signal_hs_eq hc hs).trans h
  · rw [he,sub_self]
    simp [size,HS]

lemma level_energy (a b : ℝ) :
    trace (level 0 * readout a b) = (a:ℂ) ∧ trace (level 1 * readout a b) = (b:ℂ) := by
  simp [level,readout,diag_mul,trace_diag,point]

def exchange : M := !![0,1;1,0]

lemma exchange_unit : exchangeᴴ*exchange = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [exchange,Matrix.mul_apply,Fin.sum_univ_two]

lemma exchange_levels : rotate exchange (level 0) = level 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rotate,exchange,level,diag,Matrix.mul_apply,Fin.sum_univ_two,point,Matrix.vecMul,dotProduct]

/-- The map transports *all* states unitarily. Even equal separate phase
readings at every scale do not determine a calibrated energy gap. -/
theorem energy_counter {a b : ℝ} (hab : a ≠ b) :
    CPTP (rotate exchange) ∧ allScales (rotate exchange) ∧
    (∀ (c : ℝ), 0 ≤ c → ∃ Y Z' : M,
      signalAt c (level 0) Y ∧ signalAt c (rotate exchange (level 0)) Z' ∧
      size (phaseAverage Y) = size (phaseAverage Z') ∧
      size (Y-phaseAverage Y) = size (Z'-phaseAverage Z')) ∧
    trace (level 0 * readout a b) ≠ trace (rotate exchange (level 0) * readout a b) := by
  refine ⟨rotate_cptp exchange_unit,all_of_conjugation ⟨exchange,exchange_unit,
    Matrix.mul_eq_one_comm.mp exchange_unit,fun _ => rfl⟩,?_,?_⟩
  · intro c hc
    obtain ⟨Y,hY,h1,h2⟩ := (level_signal hc 0).2
    obtain ⟨Z',hZ,h3,h4⟩ := (level_signal hc 1).2
    rw [exchange_levels]
    exact ⟨Y,Z',hY,hZ,h1.trans h3.symm,h2.trans h4.symm⟩
  · rw [exchange_levels,(level_energy a b).1,(level_energy a b).2]
    exact fun e => hab (Complex.ofReal_injective e)

end Qubit

end Kraus

end SymmetryOrder

end
