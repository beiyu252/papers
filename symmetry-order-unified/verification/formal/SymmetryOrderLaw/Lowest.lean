import SymmetryOrderLaw.Density

/-!
Recover every normalized spectral projection from the operational minimum
condition on a dense family of trials. For the next eigenvalue a, add only
positive multiples of previously recovered blocks. This lifts every lower
eigenvalue to a+1 without changing higher layers. Normalize at the end.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder InnerProductSpace

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {A B : Mat d}

variable {K D : Set (Mat d)}

def positiveRay (K : Set (Mat d)) (X : Mat d) : Prop :=
  ∃ (r : ℝ) (Y : Mat d), 0 < r ∧ Y ∈ K ∧ X = r • Y

omit [Fintype d] [DecidableEq d] in
theorem ray_of_mem (h : A ∈ K) : positiveRay K A := ⟨1,A,one_pos,h,(one_smul _ _).symm⟩

omit [Fintype d] [DecidableEq d] in
theorem ray_add (hv : Convex ℝ K) (ha : positiveRay K A) (hb : positiveRay K B) :
    positiveRay K (A+B) := by
  obtain ⟨r,X,hr,hx,e⟩ := ha
  obtain ⟨s,Y,hs,hy,f⟩ := hb
  have h := add_pos hr hs
  refine ⟨r+s,_,h,hv hx hy (div_nonneg hr.le h.le) (div_nonneg hs.le h.le)
    (by rw [← add_div, div_self h.ne']), ?_⟩
  rw [smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ h.ne', mul_div_cancel₀ _ h.ne', e, f]

def raised (ha : A.IsHermitian) (a : ℝ) :=
  A + ∑ b ∈ (levels ha).filter (· < a), (a+1-b) • block ha b

theorem raised_ray (ha : A.IsHermitian) (hv : Convex ℝ K) (haK : A ∈ K) (a : ℝ)
    (hprev : ∀ b ∈ levels ha, b < a → normalized ha b ∈ K) :
    positiveRay K (raised ha a) := by
  have hp (b : ℝ) (hb : b ∈ (levels ha).filter (· < a)) :
      positiveRay K ((a+1-b) • block ha b) := by
    obtain ⟨hb',lt⟩ := mem_filter.mp hb
    have hs := size_positive ha hb'
    refine ⟨(a+1-b)*sizeOfBlock ha b, normalized ha b, mul_pos (by linarith) hs,
      hprev b hb' lt, ?_⟩
    rw [normalized, smul_smul, mul_assoc, mul_inv_cancel₀ hs.ne', mul_one]
  unfold raised
  generalize ht : (levels ha).filter (· < a) = t at hp ⊢
  clear ht
  induction t using Finset.induction_on with
  | empty => simpa using ray_of_mem haK
  | @insert b t hn ih =>
    rw [sum_insert hn, add_left_comm, add_comm ((a+1-b) • block ha b)]
    exact ray_add hv (ih (fun x hx => hp x (mem_insert_of_mem hx))) (hp b (mem_insert_self b t))

def excess (a b : ℝ) : ℝ := if b < a then 1 else b-a

theorem raised_score (ha : A.IsHermitian) (a : ℝ) (hb : State B) :
    reading (raised ha a) B - a =
      ∑ b ∈ levels ha, excess a b * reading (block ha b) B := by
  have hadd (X Y : Mat d) : reading (X+Y) B = reading X B + reading Y B := by
    simp only [reading, add_mul, trace_add, Complex.add_re]
  have hmass : a = ∑ b ∈ levels ha, a * reading (block ha b) B := by
    rw [← Finset.mul_sum, level_sum ha hb, mul_one]
  unfold raised
  rw [hadd, read_sum_left, ← level_mean ha B, sum_filter, ← Finset.sum_add_distrib]
  conv_lhs =>
    rhs
    rw [hmass]
  rw [← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro b _
  by_cases h : b < a
  · simp only [if_pos h, read_left, excess]
    ring
  · simp only [if_neg h, excess]
    ring

theorem excess_nonneg (a b : ℝ) : 0 ≤ excess a b := by
  unfold excess
  split <;> linarith

theorem raised_floor (ha : A.IsHermitian) (a : ℝ) (hb : State B) :
    a ≤ reading (raised ha a) B := by
  rw [← sub_nonneg, raised_score ha a hb]
  exact Finset.sum_nonneg fun b _ => mul_nonneg (excess_nonneg a b) (block_nonneg ha b hb)

theorem raised_normal (ha : A.IsHermitian) {a : ℝ} (ha' : a ∈ levels ha) :
    reading (raised ha a) (normalized ha a) = a := by
  rw [← sub_eq_zero, raised_score ha a (normal_state ha ha')]
  apply Finset.sum_eq_zero
  intro b _
  rw [block_read ha ha']
  by_cases h : b = a <;> simp [h, excess]

theorem raised_flat (ha : A.IsHermitian) {a : ℝ} (ha' : a ∈ levels ha) (hb : State B)
    (e : reading (raised ha a) B = a) : reading (block ha a) B = 1 := by
  have h0 := raised_score ha a hb
  rw [e, sub_self, eq_comm] at h0
  have hz := (Finset.sum_eq_zero_iff_of_nonneg (fun b (_ : b ∈ levels ha) =>
    mul_nonneg (excess_nonneg a b) (block_nonneg ha b hb))).mp h0
  have hm := level_sum ha hb
  rw [Finset.sum_eq_single_of_mem a ha' (fun b hb' hne => by
    have hp : 0 < excess a b := by
      unfold excess
      split
      · exact one_pos
      · rename_i hlt
        exact sub_pos.mpr (lt_of_le_of_ne (le_of_not_gt hlt) (Ne.symm hne))
    exact (mul_eq_zero.mp (hz b hb')).resolve_left hp.ne')] at hm
  exact hm

theorem lift_layer (hk : IsCompact K) (hv : Convex ℝ K)
    (states : ∀ X ∈ K, State X) (sub : D ⊆ K) (dense : K ⊆ closure D)
    (low : LowTrials K D) (ha : A.IsHermitian) (haK : A ∈ K)
    {a : ℝ} (ha' : a ∈ levels ha)
    (prev : ∀ b ∈ levels ha, b < a → normalized ha b ∈ K) :
    normalized ha a ∈ K := by
  obtain ⟨r,U,hr,hu,eq⟩ := raised_ray ha hv haK a prev
  have hn := raised_normal ha ha'
  apply recover_face hk hv states sub dense low hu (normal_state ha ha')
  · intro X hx
    have hs := raised_floor ha a (states X hx)
    rw [eq, read_left] at hn hs
    exact (mul_le_mul_iff_right₀ hr).mp (hn.trans_le hs)
  · intro X hx e
    have hq : reading (raised ha a) X = a := by
      rw [eq, read_left] at hn ⊢
      exact (congrArg (r * ·) e).trans hn
    have he : reading (block ha a) (normalized ha a) = 1 := by
      rw [block_read ha ha', if_pos rfl]
    have hx' := raised_flat ha ha' (states X hx) hq
    change reading ((sizeOfBlock ha a)⁻¹ • block ha a) X =
      reading ((sizeOfBlock ha a)⁻¹ • block ha a) (normalized ha a)
    rw [read_left, read_left, he, hx']

/-- All blocks, including the kernel, from a dense family of lowest trials. -/
theorem all_layers (hk : IsCompact K) (hv : Convex ℝ K)
    (states : ∀ X ∈ K, State X) (sub : D ⊆ K) (dense : K ⊆ closure D)
    (low : LowTrials K D) (ha : A.IsHermitian) (haK : A ∈ K)
    {a : ℝ} (ha' : a ∈ levels ha) : normalized ha a ∈ K := by
  let F := ↥(levels ha)
  have wf : WellFounded ((· < ·) : F → F → Prop) :=
    Finite.wellFounded_of_trans_of_irrefl _
  suffices h : ∀ x : F, normalized ha x.val ∈ K from h ⟨a,ha'⟩
  intro x
  apply wf.induction x
  intro y ih
  exact lift_layer hk hv states sub dense low ha haK y.property
    (fun b hb hlt => ih ⟨b,hb⟩ hlt)

end

end SymmetryOrderLaw
