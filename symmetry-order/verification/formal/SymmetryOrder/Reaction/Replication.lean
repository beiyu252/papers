import SymmetryOrder.Reaction.Counterweight

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Support

open Intrinsic Intrinsic.Spherical

/-!
# No finite extensive extension of a positive unit reading

Only finite unions of adjacent bounded slabs and monotonicity
against the whole are needed. A second argument uses two half
lines and does not need monotonicity.
-/

def piece (a : ℝ) := Ico a (a+1)

def extensive (E : Set ℝ → ℝ) :=
  (∀ x : ℝ, E (piece x) = E (piece 0)) ∧
    (∀ n : ℕ, E (Ico 0 (n+1:ℝ)) = E (Ico 0 (n:ℝ)) + E (piece n)) ∧
    (∀ n : ℕ, E (Ico 0 (n:ℝ)) ≤ E univ)

theorem slab {E : Set ℝ → ℝ} (h : extensive E) (n : ℕ) :
    E (Ico 0 (n:ℝ)) = E (Ico 0 0) + n*E (piece 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ,h.2.1 n,h.1,ih]
    ring

theorem no_positive {E : Set ℝ → ℝ} (h : extensive E) : E (piece 0) ≤ 0 := by
  by_contra! p
  obtain ⟨n,w⟩ := exists_nat_gt ((E univ-E (Ico 0 0))/E (piece 0))
  have q := (div_lt_iff₀ p).mp w
  have z := h.2.2 n
  rw [slab h n] at z
  linarith

theorem cannot_extend {E : Set ℝ → ℝ} (h : extensive E) {G k : ℝ} (g : 0 < G)
    (p : 0 ≤ k) (s t : ℝ) :
    let i := D.info s (line s) 0 1 0
    E (piece 0) ≠ 4*π*(send (D.test t) (line t) k 1).read i G k := by
  have i := (unchanging s).2.1.trans (source t).2.2.2.2.symm
  have r : 0 < (D.test t).I := by rw [(source t).2.2.2.2]; norm_num
  have f : (line t).B = diagonal (1/(1:ℝ)^2) 0 0 := (field _ _).2.2
  have v := cost one_pos g p
  rw [lineCost,one_pow,mul_one] at v
  dsimp only
  rw [i,decoder r _ _ p,f,one_pow]
  exact (lt_of_le_of_lt (no_positive h) v).ne

theorem signed (E : Set ℝ → ℝ) (shift : E (Ici 0) = E (Ici 1))
    (cut : E (Ici 0) = E (piece 0)+E (Ici 1)) :
    E (piece 0) = 0 := by linarith

end SymmetryOrder.Reaction.Support
