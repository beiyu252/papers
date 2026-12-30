import SymmetryOrder.Quantum.Spectral
import SymmetryOrder.Quantum.Countable

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-!
# The exact three-reading equivalence on matrix states

The detector uses the rational functional calculus itself. In particular
the hypotheses do not require an eigenbasis, ordering or a witness that
the output has any specified spectrum.
-/

open Probe
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]

def detector (c : ℝ) (X : Mat ι) :=
  (trace ((X*X)*(1+(c:ℂ) • (X*X))⁻¹)).re

def conjugation (E : Mat ι → Mat ι) :=
  ∃ U : Mat ι, Uᴴ*U = 1 ∧ U*Uᴴ = 1 ∧ ∀ X, E X = U*X*Uᴴ

def three (p : ι → ℝ) (c : ℝ) (E : Mat ι → Mat ι) :=
  detector c (E (mixed ι)) = detector c (mixed ι) ∧
  detector c (E (diag p)) = detector c (diag p) ∧
  detector c (E (plus ι)) = detector c (plus ι)

def allScales (E : Mat ι → Mat ι) :=
  ∀ X, State X → ∀ c : ℝ, 0 ≤ c → detector c (E X) = detector c X

def rotate (V X : Mat ι) := V*X*Vᴴ

lemma rotate_mul {V : Mat ι} (h : Vᴴ*V = 1) (X Y : Mat ι) :
    rotate V X * rotate V Y = rotate V (X*Y) := by
  unfold rotate
  rw [← Matrix.mul_assoc,← Matrix.mul_assoc,← Matrix.mul_assoc,Matrix.mul_assoc (V*X),
    h,Matrix.mul_one,Matrix.mul_assoc V]

lemma diag_mul (x y : ι → ℝ) : diag x * diag y = diag (fun i => x i*y i) := by
  simp [diag,diagonal_mul_diagonal]

omit [Fintype ι] in
lemma diag_one : diag (fun _ : ι => 1) = 1 := by simp [diag]

lemma eval {c : ℝ} (hc : 0 ≤ c) {V : Mat ι} (hv : Vᴴ * V = 1) (x : ι → ℝ) :
    let X := rotate V (diag x)
    (X*X)*(1+(c:ℂ) • (X*X))⁻¹ = rotate V (diag (fun i => f c (x i))) := by
  have hv' := Matrix.mul_eq_one_comm.mp hv
  let w := fun i => x i * x i
  let a := fun i => 1+c*w i
  let b := fun i => (a i)⁻¹
  have hp (i : ι) : a i ≠ 0 := by
    simpa only [a,w,pow_two] using (denom_pos hc (x i)).ne'
  have hd : 1 + (c:ℂ) • diag w = diag a := by
    ext i j
    by_cases h : i = j <;> simp [diag,a,h]
  have eqn : 1 + (c:ℂ) • rotate V (diag w) = rotate V (diag a) := by
    rw [← hd,rotate,rotate,Matrix.mul_add,Matrix.add_mul,Matrix.mul_one,hv',
      Matrix.mul_smul,Matrix.smul_mul]
  have hi : (rotate V (diag a))⁻¹ = rotate V (diag b) := by
    apply Matrix.inv_eq_right_inv
    rw [rotate_mul hv,diag_mul,show (fun i => a i*b i) = fun _ => 1 from
      funext (fun i => mul_inv_cancel₀ (hp i)), diag_one,rotate,Matrix.mul_one,hv']
  dsimp only
  rw [rotate_mul hv,diag_mul,eqn,hi,rotate_mul hv,diag_mul]
  simp only [b,a,w,f,pow_two,div_eq_mul_inv]

theorem detector_spectrum {c : ℝ} (hc : 0 ≤ c) {X : Mat ι} {x : ι → ℝ}
    (h : Spectrum X x) : detector c X = score c x := by
  obtain ⟨_,V,hV,_,rfl⟩ := h
  change detector c (rotate V (diag x)) = _
  rw [detector,eval hc hV x,rotate,trace_rotate _ hV,trace_diag,Complex.ofReal_re]
  rfl

theorem signal_hs {c : ℝ} (hc : 0 ≤ c) {V : Mat ι} (hv : Vᴴ*V = 1) (x : ι → ℝ) :
    (HS (rotate V (diag (fun i => Levels.response c (x i))))).re =
      detector c (rotate V (diag x)) := by
  have he := conjugation_hs V hv (diag (fun i => Levels.response c (x i)))
  rw [show HS (rotate V _) = _ from he,HS,diag_adj,diag_mul,trace_diag,Complex.ofReal_re,
    detector,eval hc hv x,rotate,trace_rotate _ hv,trace_diag,Complex.ofReal_re]
  exact Finset.sum_congr rfl (fun i _ => by rw [← sq,Levels.response_sq hc])

theorem preserved_iff {X Y : Mat ι} (hx : State X) (hy : State Y)
    {c : ℝ} (hc : 0 ≤ c) : Preserved c X Y ↔ detector c Y = detector c X := by
  constructor
  · rintro ⟨x,y,h1,h2,_,he⟩
    rw [detector_spectrum hc h1,detector_spectrum hc h2,he]
  · intro h
    obtain ⟨x,hx⟩ := spectral hx
    obtain ⟨y,hy⟩ := spectral hy
    obtain ⟨σ,hσ⟩ := align x y
    exact ⟨x,y ∘ σ,hx,hy.permute σ,hσ,by
      rw [← detector_spectrum hc (hy.permute σ),← detector_spectrum hc hx,h]⟩

theorem all_of_conjugation {E : Mat ι → Mat ι} (hu : conjugation E) : allScales E := by
  obtain ⟨U,hU,_,h⟩ := hu
  intro X hX c hc
  obtain ⟨x,hx⟩ := spectral hX
  obtain ⟨z,y,hz,hy,_,he⟩ := conjugation_response hx hU c
  rw [h,detector_spectrum hc hy,detector_spectrum hc hz,he]

theorem three_iff [Nonempty ι] (K : α → Mat ι) (tp : TP K)
    {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) :
    (three p c (channel K) ↔ conjugation (channel K)) ∧
    (conjugation (channel K) ↔ allScales (channel K)) := by
  have h1 : three p c (channel K) → conjugation (channel K) := by
    rintro ⟨hu,hd,hp'⟩
    have h (X : Mat ι) (hx : State X) :=
      (preserved_iff hx (channel_state K tp hx) hc).mpr
    exact three_response K hc ht p hi tp (h _ mixed_spectrum.state hu)
      (h _ (spectrum_diagonal hp).state hd) (h _ plus_state hp')
  have h2 : allScales (channel K) → three p c (channel K) := fun h =>
    ⟨h _ mixed_spectrum.state c hc,h _ (spectrum_diagonal hp).state c hc,h _ plus_state c hc⟩
  exact ⟨⟨h1,h2 ∘ all_of_conjugation⟩,⟨all_of_conjugation,h1 ∘ h2⟩⟩

end Kraus

end SymmetryOrder

end
