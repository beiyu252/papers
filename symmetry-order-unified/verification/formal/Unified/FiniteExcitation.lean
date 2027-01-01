import Unified.WeylRelations

/-! On the algebraic span of coherent vectors, an unused oscillator has
its vacuum matrix coefficient exactly, irrespective of the other modes. -/
noncomputable section
namespace Unified.Coherent
open Slab Filter Set
open scoped ComplexInnerProductSpace

variable {I H : Type*} {d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

def kick (d : I → ℝ) (b : ℝ) (i : I) : Phase I := Finsupp.single i (0,2*d i*b)

def gauss (b : ℝ) := Complex.exp ((-b^2/2 : ℝ):ℂ)

theorem kick_size (hd : ∀ i, 0 < d i) (b : ℝ) (i : I) :
    size d (kick d b i) = b^2 := by
  rw [kick,size_atom,cost]
  have p := hd i
  simp [mul_div_cancel_left₀ _ (mul_pos (by norm_num : (0:ℝ)<2) p).ne']

theorem kick_disjoint (b : ℝ) (i : I) (z : Phase I) (hz : z i = 0) :
    symp (kick d b i) z = 0 ∧ size d (kick d b i + z) = size d (kick d b i) + size d z := by
  constructor
  · rw [kick,Slab.atom,hz]
    simp [bracket]
  · apply size_split
    intro j
    by_cases h : j = i
    · exact Or.inr (h ▸ hz)
    · exact Or.inl (Finsupp.single_eq_of_ne h)

theorem off_support (z : Phase I) : ∀ᶠ i in cofinite, z i = 0 := by
  rw [eventually_cofinite]
  exact z.finite_support

variable (G : Family d H)

theorem fresh (hd : ∀ i, 0 < d i) (b : ℝ) (x y : Phase I) :
    ∀ᶠ i in cofinite, ⟪G.ket x,G.W (kick d b i) (G.ket y)⟫ =
      gauss b * ⟪G.ket x,G.ket y⟫ := by
  filter_upwards [off_support x,off_support y] with i hx hy
  have h := (kick_disjoint (d := d) b i (y-x) (by simp [hx,hy])).2
  have gy := (kick_disjoint (d := d) b i y hy).1
  have gx := (kick_disjoint (d := d) b i x hx).1
  rw [G.action,twist,gy,neg_zero,phase_zero,one_smul,G.overlap,G.overlap,kernel,kernel,
    add_sub_assoc,plus_right,anti x (kick d b i),gx,neg_zero,zero_add]
  unfold amplitude gauss
  rw [h,kick_size hd,neg_add,add_div,Complex.ofReal_add,Complex.exp_add,mul_assoc]

def finiteVectors (G : Family d H) : Submodule ℂ H := Submodule.span ℂ (range G.ket)

theorem finite_coeff (hd : ∀ i, 0 < d i) (b : ℝ) {x y : H}
    (hx : x ∈ finiteVectors G) (hy : y ∈ finiteVectors G) :
    ∀ᶠ i in cofinite, ⟪x,G.W (kick d b i) y⟫ = gauss b * ⟪x,y⟫ := by
  unfold finiteVectors at hx hy
  induction hx using Submodule.span_induction with
  | zero => simp
  | add x₁ x₂ _ _ e f =>
    filter_upwards [e,f] with i a c
    rw [inner_add_left,inner_add_left,a,c,mul_add]
  | smul r x _ h =>
    filter_upwards [h] with i a
    rw [inner_smul_left,inner_smul_left,a,mul_left_comm]
  | mem x hx =>
    obtain ⟨u,rfl⟩ := hx
    induction hy using Submodule.span_induction with
    | zero => simp
    | add y₁ y₂ _ _ e f =>
      filter_upwards [e,f] with i a c
      rw [map_add,inner_add_right,inner_add_right,a,c,mul_add]
    | smul r y _ h =>
      filter_upwards [h] with i a
      rw [map_smul,inner_smul_right,inner_smul_right,a,mul_left_comm]
    | mem y hy =>
      obtain ⟨v,rfl⟩ := hy
      exact fresh G hd b u v

end Unified.Coherent
