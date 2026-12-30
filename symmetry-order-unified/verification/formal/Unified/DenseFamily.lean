import Unified.Rays

/-! A strict weakening. The rays are not convex, miss white, and
are not closed under any fixed proper contraction. -/
noncomputable section
namespace Unified.Rays
open Matrix SymmetryOrderLaw
open Limits Settings
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder Matrix.Norms.Operator ContDiff

variable {I : Type} [Fintype I] [DecidableEq I] {γ : ℝ → Mat I}

theorem not_convex (hne : γ 0 ≠ mixed I) : ¬Convex ℝ (family γ) := by
  obtain ⟨x,hx,xp,lt⟩ := exists_irrational_btwn (show (0:ℝ) < 1/2 by norm_num)
  have hx' : allowed x := .inr ⟨⟨xp,by linarith⟩,hx⟩
  let p := (1/2-x)/(1-x)
  have den : 0 < 1-x := by linarith
  have h : 0 < p := div_pos (sub_pos.mpr lt) den
  have b : p < 1 := (div_lt_one den).mpr (by linarith)
  have eq : p+(1-p)*x=1/2 := by unfold p; field_simp; ring
  intro cv
  obtain ⟨r,ar,e⟩ := cv (contains γ) (show testPath γ x ∈ family γ from ⟨x,hx',rfl⟩)
    h.le (sub_nonneg.mpr b.le) (by ring)
  have val : blend (γ 0) r = blend (γ 0) (1/2) := by
    have a : p • γ 0 + (1-p) • blend (γ 0) x = blend (γ 0) r := congrFun e 0
    rw [← a]
    simp only [blend,smul_add,smul_smul,← add_assoc,← add_smul,eq,
      show (1-p)*(1-x)=1-1/2 by linarith]
  have rr := blend_inj hne val
  subst r
  rcases ar with a|⟨_,u⟩
  · norm_num at a
  · exact u.ne_rational 1 2 (by norm_num)

theorem avoids (hne : ∀ t, γ t ≠ mixed I) : ¬visits (family γ) := by
  rintro ⟨ρ,⟨r,hr,rfl⟩,t,e⟩
  apply (interior hr).1.ne'
  apply blend_inj (hne t)
  simpa [testPath,blend] using e

variable [Nonempty I]

def endpoint (v : ∀ t, State (γ t)) (t : ℝ) (r : Rate) : Snapshot I :=
  ⟨blend (γ t) r.val,states_convex (v t) (white_state I)
    r.2.1 (sub_nonneg.mpr r.2.2) (by ring)⟩

theorem endpoint_continuous (v : ∀ t, State (γ t)) (t : ℝ) :
    Continuous (endpoint v t) := by
  unfold endpoint blend
  fun_prop

theorem ray_limit (v : ∀ t, State (γ t)) (s t : ℝ) (r : Rate) :
    (endpoint v s r,endpoint v t r) ∈ closure (pairs (family γ) s t) := by
  let F (x : Rate) := (endpoint v s x,endpoint v t x)
  have m : Set.MapsTo F {x : Rate | allowed x.val} (pairs (family γ) s t) :=
    fun x hx => ⟨testPath γ x,⟨_,hx,rfl⟩,rfl,rfl⟩
  exact m.closure ((endpoint_continuous v s).prodMk (endpoint_continuous v t)) (dense r)

theorem near (v : ∀ t, State (γ t)) : nearWhite (family γ) := by
  let r : Rate := ⟨0,le_rfl,zero_le_one⟩
  have m : Set.MapsTo (endpoint v 0) {x : Rate | allowed x.val} (observed (family γ)) :=
    fun x hx => ⟨testPath γ x,⟨_,hx,rfl⟩,0,rfl⟩
  have h : endpoint v 0 r = white I := Subtype.ext (by simp [endpoint,blend,r,white])
  rw [nearWhite,← h]
  exact m.closure (endpoint_continuous v 0) (dense r)

theorem two_time (v : ∀ t, State (γ t)) : twoTimeMix (family γ) := by
  intro s t
  refine ⟨1/2,by constructor <;> norm_num,?_⟩
  rintro ⟨P,Q⟩ ⟨_,⟨x,hx,rfl⟩,h,k⟩ ⟨U,V⟩ ⟨_,⟨y,hy,rfl⟩,a,b⟩
  let r : Rate := ⟨(x+y)/2,by constructor <;>
    linarith [(interior hx).1,(interior hx).2,(interior hy).1,(interior hy).2]⟩
  have eq (w) : (1/2:ℝ) • testPath γ x w + (1-1/2:ℝ) • testPath γ y w =
      (endpoint v w r).1 := by
    unfold testPath endpoint r blend
    dsimp only
    module
  convert ray_limit v s t r using 1
  apply Prod.ext <;> apply Subtype.ext
  · have e := eq s
    rw [h,a] at e
    exact e
  · have e := eq t
    rw [k,b] at e
    exact e

end Unified.Rays
