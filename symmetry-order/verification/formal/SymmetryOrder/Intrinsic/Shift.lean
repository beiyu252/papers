import SymmetryOrder.Intrinsic.Nonlinear

noncomputable section

open Real
namespace SymmetryOrder.Intrinsic.Shift

open Directional Directional.Axes Rate

/-!
# Recovering the rates without taking a matrix square root

The second compound alone misses the sign and can vanish at a
nonzero rate. Two isotropic settings suffice on all ranks. The
unknown tensor is used only on the transmitter side.
-/

def sphere (a : ℝ) := pack a a a 0 0 0
def move (a : ℝ) (H : Six ℝ) := H + sphere a
def reflected (a : ℝ) (H : Six ℝ) := -H - sphere (2*a)

theorem polynomial (a : ℝ) (H : Six ℝ) :
    cof (move a H) = cof H + a • (sphere (trace3 H) - H) + sphere (a^2) := by
  funext j
  fin_cases j <;> simp [cof,move,sphere,trace3] <;> ring

theorem even (a : ℝ) (H : Six ℝ) : cof (move a (reflected a H)) = cof (move a H) := by
  funext j
  fin_cases j <;> simp [cof,move,sphere,reflected] <;> ring

theorem blind (x : ℝ) : cof (pack x 0 0 0 0 0) = 0 := by
  funext j
  fin_cases j <;> simp [cof]

def restore (D : Six ℝ) : Six ℝ := sphere (trace3 D / 2) - D

theorem invert (H : Six ℝ) :
    restore (cof (move 1 H) - cof (move 0 H) - sphere 1) = H := by
  rw [polynomial,polynomial,zero_smul,one_smul,zero_pow (by decide),one_pow]
  funext j
  fin_cases j <;> simp [restore,trace3,sphere] <;> ring

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)

def observed (H : Six ℝ) (a : ℝ) (c : Six ℝ) :=
  (sym P (move a H) c, ord P (move a H) c)

theorem one_fails (a : ℝ) :
    ∃ H K, H ≠ K ∧ observed P H a = observed P K a := by
  let H : Six ℝ := pack 0 0 0 1 0 0
  refine ⟨H,reflected a H,?_,?_⟩
  · intro h
    have e := congrFun h 3
    norm_num [reflected,sphere,H] at e
  funext c
  simp only [observed,sym,ord,setting,even]

def unpack (i : ℝ) (s : Six ℝ → ℝ) : Six ℝ := (1/3:ℝ) • reconstruct i s

def solve (i : ℝ) (s : ℝ → Six ℝ → ℝ) :=
  restore (unpack i (s 1) - unpack i (s 0) - sphere 1)

variable {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i)
include hi law

theorem get (K : Six ℝ) : unpack i (sym P K) = cof K := by
  have e : P.I = i := (Intrinsic.sum P 0 0).symm.trans (law 0 0)
  have f : sym P K = signal i (Axes.read (setting K)) :=
    funext fun c => (formula P (setting K) c).1.trans (by rw [e])
  rw [unpack,f,seven hi,setting,smul_smul]
  norm_num

theorem two (H : Six ℝ) : solve i (fun a => sym P (move a H)) = H := by
  unfold solve
  rw [get P hi law,get P hi law,invert]

end SymmetryOrder.Intrinsic.Shift
