import Unified.JointOrbit

/-! Taking adjoints swaps the two test vectors in a real matrix
coefficient. This turns joint approximation into simultaneous
approximation for an operator and its adjoint. -/
noncomputable section
namespace Unified.Amplify
open Set ContinuousLinearMap
open scoped ComplexInnerProductSpace

variable {I H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (b : I → Bool)

omit [InnerProductSpace ℂ H] [CompleteSpace H] in
theorem mask_bound (x : Pile I H) :
    Memℓp (fun i => if b i then x i else 0) 2 := by
  apply dominated x
  intro i
  split
  · exact le_rfl
  · simp

def mask (x : Pile I H) : Pile I H := ⟨_,mask_bound b x⟩

def choose (x y : Pile I H) := mask b x + mask (fun i => !(b i)) y

omit [InnerProductSpace ℂ H] [CompleteSpace H] in
theorem choose_at (x y : Pile I H) (i : I) :
    choose b x y i = if b i then x i else y i := by
  change (if b i then x i else 0) + (if !(b i) then y i else 0) = _
  cases h : b i <;> simp

def tests (x : Pile I H) : (H →L[ℂ] H) →ₗ[ℝ] Pile I H where
  toFun T := choose b (liftOp T x) (liftOp (star T) x)
  map_add' T U := by
    apply lp.ext
    funext i
    simp only [lp.coeFn_add,Pi.add_apply,choose_at,lift_at,star_add,add_apply]
    split <;> rfl
  map_smul' a T := by
    apply lp.ext
    funext i
    simp only [RingHom.id_apply,lp.coeFn_smul,Pi.smul_apply,choose_at,lift_at,
      star_smul,star_trivial,smul_apply]
    split <;> rfl

theorem tests_at (x : Pile I H) (T : H →L[ℂ] H) (i : I) :
    tests b x T i = if b i then T (x i) else star T (x i) := choose_at _ _ _ _

attribute [local instance] InnerProductSpace.complexToReal

omit [CompleteSpace H] in
theorem real_sum (x y : Pile I H) :
    inner ℝ x y = ∑' i, (⟪x i,y i⟫).re := by
  rw [real_inner_eq_re_inner ℂ,lp.inner_eq_tsum]
  exact Complex.re_tsum (lp.summable_inner x y)

theorem pairing (x y : Pile I H) (L : H →L[ℂ] H) :
    inner ℝ (tests b x L) y = inner ℝ (liftOp L (choose b x y)) (choose b y x) := by
  rw [real_sum,real_sum]
  refine tsum_congr fun i => ?_
  rw [tests_at,lift_at,choose_at,choose_at]
  split
  · rfl
  · rw [star_eq_adjoint,adjoint_inner_left,← inner_conj_symm,Complex.conj_re]

theorem double_approximation (S : StarSubalgebra ℂ (H →L[ℂ] H))
    {T : H →L[ℂ] H} (hT : T ∈ centralizer (centralizer (S : Set _))) (x : Pile I H) :
    tests b x T ∈ closure (tests b x '' (S : Set _)) := by
  let K := (S.toSubalgebra.toSubmodule.restrictScalars ℝ).map (tests b x)
  change tests b x T ∈ K.topologicalClosure
  rw [← K.orthogonal_orthogonal_eq_closure,Submodule.mem_orthogonal']
  intro y hy
  rw [pairing]
  have eql : EqOn (fun z => inner ℝ z (choose b y x)) (fun _ => (0:ℝ))
      ((fun L => liftOp L (choose b x y)) '' (S : Set _)) := by
    rintro _ ⟨L,hL,rfl⟩
    exact (pairing b x y L).symm.trans ((K.mem_orthogonal y).mp hy _ ⟨L,hL,rfl⟩)
  exact eql.closure (continuous_id.inner continuous_const) continuous_const
    (joint_approximation S (choose b x y) hT)

end Unified.Amplify
