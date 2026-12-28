import SymmetryOrder.Reaction.Born

noncomputable section

open Matrix Finset Set
open scoped ComplexOrder

namespace SymmetryOrder.Reaction.Copies

/-!
# The projective sample average realizes the bound
-/

variable {N : ℕ}

def block (y : Word N) : Mat N := diagonal fun x => if x = y then 1 else 0

theorem effect (y : Word N) : (block y).PosSemidef := by
  apply PosSemidef.diagonal
  intro x
  change (0:ℂ) ≤ if x = y then 1 else 0
  split_ifs <;> simp

theorem complete (N : ℕ) : (∑ y : Word N, block y) = 1 := by
  apply Matrix.ext
  intro i j
  rw [Matrix.sum_apply,Matrix.one_apply]
  by_cases e : i = j
  · simp [block,e]
  simp [block,e]

def sample (N : ℕ) (a g : ℝ) : Instrument N (Word N) :=
  ⟨block,effect,complete _,fun x => (g/N)*score x+a⟩

theorem realized (n : 0 < N) (a g z : ℝ) :
    (sample N a g).mean z = g*z+a ∧
    (sample N a g).noise z = g^2*(1-z^2)/N := by
  have b (x y : Word N) :
      (sample N a g).conditional x y = if x = y then 1 else 0 := by
    by_cases h : x = y <;> simp [Instrument.conditional,sample,block,h]
  have f : (sample N a g).f = fun x => (g/N)*score x+a := by
    funext x
    simp only [Instrument.f,b,ite_mul,one_mul,zero_mul,sum_ite_eq,Finset.mem_univ,if_true]
    rfl
  have v : (sample N a g).v = 0 := by
    funext x
    simp only [Instrument.v,b,ite_mul,one_mul,zero_mul,sum_ite_eq,Finset.mem_univ,if_true,f]
    simp [sample]
  rw [Instrument.expectation,Instrument.exact,f,v]
  exact ⟨(sharp n a g z).1 z,(sharp n a g z).2⟩

theorem density_bound {Y : Type*} [Fintype Y] (M : Instrument N Y) (n : 0 < N)
    {a z : ℝ} (p : 0 < a) (h : |z| ≤ 1)
    (response : ∀ x, |x| ≤ 1 → M.mean x = (3+x)/a^2) :
    (1-z^2)/(N*a^4) ≤ M.noise z := by
  have k : M.mean = fun t => avg t M.f := funext M.expectation
  have w : HasDerivAt M.mean ((∑ x, diff z x*M.f x)/2^N) z := by
    rw [k]
    exact derivative z M.f
  have u := uniqueDiffOn_Icc (by norm_num : (-1:ℝ) < 1) z (abs_le.mp h)
  have f : HasDerivWithinAt M.mean (1/a^2) (Icc (-1) 1) z :=
    (((hasDerivAt_id' z).const_add (3:ℝ)).div_const (a^2)).hasDerivWithinAt.congr
      (fun x hx => response x (abs_le.mpr hx)) (response z h)
  have d : HasDerivAt M.mean (1/a^2) z := by
    rw [← f.derivWithin u,w.hasDerivWithinAt.derivWithin u]
    exact w
  convert M.limit n h d using 1
  field_simp

end SymmetryOrder.Reaction.Copies
