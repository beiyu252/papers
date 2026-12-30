import Unified.StrictPolynomial

/-! An interior reading at one extra prior forces a strict convex
combination of polynomials, by uniqueness of the full linear system. -/
noncomputable section
namespace Unified.Hybrid
open Finset Sampling Polynomial
open SymmetryOrder.Probe (Prob)

theorem barycenter {x y z A B : ℝ} (xy : x < y) (yz : y < z) (u : 0 < A) (v : 0 < B) :
    ∃ a b : ℝ, 0 < a ∧ 0 < b ∧ a+b = 1 ∧
      a*(x*A) + b*(z*B) = y*(a*A+b*B) := by
  let m := (z-y)*B
  let n := (y-x)*A
  have hm : 0 < m := mul_pos (sub_pos.mpr yz) v
  have hn : 0 < n := mul_pos (sub_pos.mpr xy) u
  have d := add_pos hm hn
  refine ⟨m/(m+n),n/(m+n),div_pos hm d,div_pos hn d,by rw [← add_div,div_self d.ne'],?_⟩
  field_simp
  unfold m n
  ring

theorem observed_increases {d : ℕ} (hd : 0 < d) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    StrictMono (observedR d t) := by
  intro x y h
  have a : 0 < (d:ℝ)⁻¹ := by positivity
  exact div_lt_div_of_pos_right
    (add_lt_add_right (add_lt_add_right (div_lt_div_of_pos_right h (sub_pos.mpr ht.2)) _) _)
    (pow_pos (add_pos (shift_pos a ht) a) 2)

variable {I : Type} [Fintype I] [Nonempty I] {p q w : I → ℝ}
variable {T : Finset ℝ} {t v : ℝ}

theorem polynomial_between (hp : Prob p) (hq : Prob q) (hw : Prob w)
    (size : T.card+2 = Fintype.card I) (inside : ∀ s ∈ T, s ∈ Set.Ioo (0:ℝ) 1)
    (u : ∀ s ∈ T, gain p s = gain w s) (z : ∀ s ∈ T, gain q s = gain w s)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) (l : gain p t < gain w t) (r : gain w t < gain q t) :
    ∃ a b : ℝ, 0 < a ∧ 0 < b ∧ a+b = 1 ∧ poly w univ = a • poly p univ + b • poly q univ := by
  have fresh : t ∉ T := fun h => l.ne (u t h)
  have sz : (insert t T).card + 1 = Fintype.card I := by rw [card_insert_of_notMem fresh,size]
  have ok (s : ℝ) (m : s ∈ insert t T) : s ∈ Set.Ioo (0:ℝ) 1 := by
    rcases mem_insert.mp m with rfl|h
    · exact ht
    · exact inside s h
  have mono := observed_increases (d:=Fintype.card I) Fintype.card_pos ht
  obtain ⟨a,b,ha,hb,ab,h⟩ := barycenter (mono l) (mono r)
    (gain_resolvent hp.1 hp.2 ht).1 (gain_resolvent hq.1 hq.2 ht).1
  refine ⟨a,b,ha,hb,ab,(unique_reconstruction hw.1 hw.2 sz ok).unique
    (polynomial_fits hw.1 hw.2 ok) ?_⟩
  obtain ⟨p1,p2,p3,p4⟩ := polynomial_fits hp.1 hp.2 ok
  obtain ⟨q1,q2,q3,q4⟩ := polynomial_fits hq.1 hq.2 ok
  refine ⟨?_,?_,?_,?_⟩
  · simp [p1,q1,ab]
  · simp [p2,q2,ab]
  · intro i hi
    simp [p3 i hi,q3 i hi]
  · intro s m
    have x := p4 s m
    have y := q4 s m
    dsimp only at x y ⊢
    rw [derivative_add,derivative_smul,derivative_smul,eval_add,eval_smul,eval_smul,
      eval_add,eval_smul,eval_smul,x,y]
    simp only [smul_eq_mul]
    rcases mem_insert.mp m with e|e
    · subst s
      exact h
    · rw [u s e,z s e]
      ring

theorem no_middle (hp : Prob p) (hq : Prob q) (hw : Prob w)
    (size : T.card+2 = Fintype.card I) (inside : ∀ s ∈ T, s ∈ Set.Ioo (0:ℝ) 1)
    (u : ∀ s ∈ T, gain p s = gain w s) (z : ∀ s ∈ T, gain q s = gain w s)
    (hv : v ∈ Set.Ioc (0:ℝ) 1) (e : alongEntropy w v = alongEntropy p v)
    (f : alongEntropy w v = alongEntropy q v)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) (l : gain p t < gain w t) (r : gain w t < gain q t) :
    False := by
  obtain ⟨_,_,ha,hb,ab,mix⟩ := polynomial_between hp hq hw size inside u z ht l r
  have pe := strict_polynomial hp hq hw ha hb ab mix hv e f
  have eq := SymmetryOrderLaw.all_statistics (SymmetryOrderLaw.powers_of_multiplicity p q (roots_card pe))
    (atom (weight I) t)
  exact (l.trans r).ne eq

end Unified.Hybrid
