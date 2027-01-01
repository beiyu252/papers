import Unified.PairedPurity
import Unified.DriftSamples

/-! Linear output from hidden rotating modes, stored as an extra
off-diagonal coordinate. The mode index none denotes the output. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type}

def modes : (Option N → ℂ) →ₗ[ℝ] (N → ℂ) where
  toFun z i := z (some i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def attach (f : (N → ℂ) →ₗ[ℝ] ℂ) : (N → ℂ) →ₗ[ℝ] (Option N → ℂ) where
  toFun x := fun | none => f x | some i => x i
  map_add' x y := by funext i; cases i; exact f.map_add _ _; rfl
  map_smul' r x := by funext i; cases i; exact f.map_smul _ _; rfl

def drive (D : (N → ℂ) →ₗ[ℝ] (N → ℂ)) (f : (N → ℂ) →ₗ[ℝ] ℂ) :=
  (attach f).comp (D.comp modes)

theorem forget (f : (N → ℂ) →ₗ[ℝ] ℂ) (x : N → ℂ) : modes (attach f x) = x := rfl

theorem at_zero {f : (N → ℂ) →ₗ[ℝ] ℂ} {x : N → ℂ} (h : f x = 0) :
    attach f x = attach 0 x := by
  funext i
  cases i
  · exact h
  · rfl

variable [Fintype N] {x : ℝ → N → ℂ} {D : (N → ℂ) →ₗ[ℝ] (N → ℂ)}

theorem derivative (hd : ∀ t, HasDerivAt x (D (x t)) t)
    (f : (N → ℂ) →ₗ[ℝ] ℂ) (t : ℝ) :
    HasDerivAt (fun t => attach f (x t)) (drive D f (attach f (x t))) t :=
  (attach f).toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (hd t)

theorem exact_zero (hd : ∀ t, HasDerivAt x (D (x t)) t)
    {f : (N → ℂ) →ₗ[ℝ] ℂ} {t : ℝ} (hg : HasDerivAt (fun t => f (x t)) 0 t) :
    f (D (x t)) = 0 :=
  (f.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (hd t)).unique hg

variable [DecidableEq N]

abbrev Space (N : Type) := Option N ⊕ Option N

def path (x : ℝ → N → ℂ) (f : (N → ℂ) →ₗ[ℝ] ℂ) (t : ℝ) :
    Mat (Space N) := pack (attach f (x t))

theorem dynamics (hd : ∀ t, HasDerivAt x (D (x t)) t) (f : (N → ℂ) →ₗ[ℝ] ℂ) :
    Follows (lift (drive D f)) (path x f) :=
  evolution _ (derivative hd f)

variable {f : (N → ℂ) →ₗ[ℝ] ℂ}

omit [Fintype N] [DecidableEq N] in
theorem bounds {z : N → ℂ} (hz : ∀ i, ‖z i‖ = 1) (hf : ‖f z‖ ≤ 1) (i : Option N) :
    ‖attach f z i‖ ≤ 1 := by
  cases i with
  | none => exact hf
  | some i => exact (hz i).le

theorem definite (hx : ∀ t i, ‖x t i‖ = 1) (hf : ∀ t, ‖f (x t)‖ ≤ 1) (t : ℝ) :
    State (path x f t) ∧ (path x f t).PosDef :=
  ⟨valid (bounds (hx t) (hf t)), positive (bounds (hx t) (hf t))⟩

end Unified.Sampling
