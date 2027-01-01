import Unified.DriftSamples
import Mathlib.RingTheory.MvPolynomial.Basic

/-! Polynomial dependence on a real parameter space. Coefficients
may be complex. Evaluation uses real coordinates in a fixed basis. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

abbrev RingOf (D : Type) [AddCommGroup D] [Module ℝ D] :=
  MvPolynomial (Fin (finrank ℝ D)) ℂ

def atPoint (x : D) : RingOf D →+* ℂ :=
  MvPolynomial.eval (fun i => ((finBasis ℝ D).repr x i : ℂ))

def Poly (f : D → ℂ) : Prop := ∃ p : RingOf D, ∀ x, atPoint x p = f x

theorem linear (f : D →ₗ[ℝ] ℂ) : Poly (fun x => f x) := by
  let b := finBasis ℝ D
  refine ⟨∑ i, MvPolynomial.X i * MvPolynomial.C (f (b i)),?_⟩
  intro x
  have h := congrArg f (b.sum_repr x)
  rw [map_sum] at h
  simp only [map_smul,Complex.real_smul] at h
  simpa only [atPoint,map_sum,map_mul,MvPolynomial.eval_X,MvPolynomial.eval_C] using h

theorem const (c : ℂ) : Poly (fun _ : D => c) := ⟨MvPolynomial.C c,fun _ => MvPolynomial.eval_C _⟩

theorem Poly.sub {f g : D → ℂ} (hf : Poly f) (hg : Poly g) :
    Poly (fun x => f x - g x) := by
  obtain ⟨p,h⟩ := hf
  obtain ⟨q,k⟩ := hg
  exact ⟨p-q,fun x => by rw [map_sub,h,k]⟩

theorem Poly.mul {f g : D → ℂ} (hf : Poly f) (hg : Poly g) :
    Poly (fun x => f x * g x) := by
  obtain ⟨p,h⟩ := hf
  obtain ⟨q,k⟩ := hg
  exact ⟨p*q,fun x => by rw [map_mul,h,k]⟩

theorem poly_sum {K : Type} [Fintype K] {f : K → D → ℂ}
    (h : ∀ i, Poly (f i)) : Poly (fun x => ∑ i, f i x) := by
  choose p hp using h
  exact ⟨∑ i, p i,fun x => by rw [map_sum]; exact Finset.sum_congr rfl fun i _ => hp i x⟩

def Vector (u : D → F) : Prop := ∀ ℓ : F →ₗ[ℝ] ℂ, Poly (fun x => ℓ (u x))

omit [FiniteDimensional ℝ F] in
theorem fixed (g : D →ₗ[ℝ] F) : Vector g := fun ℓ => linear (ℓ.comp g)

theorem step {u : D → F} (hu : Vector u) (g : D →ₗ[ℝ] End ℝ F) :
    Vector (fun x => g x (u x)) := by
  intro ℓ
  let b := finBasis ℝ F
  let z (i) := (Complex.ofRealCLM.toLinearMap.comp (b.coord i))
  let w (i) := ℓ.comp ((LinearMap.applyₗ (R := ℝ) (b i)).comp g)
  have e : (fun x => ℓ (g x (u x))) = fun x => ∑ i, z i (u x) * w i x := by
    funext x
    have a := congrArg (ℓ.comp (g x)) (b.sum_repr (u x))
    simp only [map_sum,map_smul,Complex.real_smul] at a
    exact a.symm
  rw [e]
  exact poly_sum (fun i => (hu (z i)).mul (linear (w i)))

end Unified.FiniteTests
