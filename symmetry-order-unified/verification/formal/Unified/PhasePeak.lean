import Unified.PhaseClosure

/-!
A real trigonometric polynomial with a unique maximum at the identity.
A finite family of time translates has a large value somewhere over each
point of the compact phase closure.
-/
noncomputable section
namespace Unified.Phases

open Set Finset
open scoped ComplexConjugate

variable {J : Type} [Fintype J] {ω : J → ℝ} {z : J → ℂ}

def peak (x : J → ℂ) := 1 + ∑ j, (1 + (x j).re)

theorem peak_cont (J : Type) [Fintype J] : Continuous (peak (J := J)) :=
  continuous_const.add (continuous_finset_sum _ fun j _ =>
    continuous_const.add (Complex.continuous_re.comp (continuous_apply j)))

theorem peak_pos (h : ∀ j, ‖z j‖ = 1) : 0 < peak z := by
  apply add_pos_of_pos_of_nonneg zero_lt_one
  apply sum_nonneg
  intro i _
  have e := (neg_le_abs _).trans (Complex.abs_re_le_norm (z i))
  rw [h i] at e
  linarith

theorem unique_re {x : ℂ} (hx : ‖x‖ = 1) (e : x.re = 1) : x = 1 := by
  have h := Complex.normSq_eq_norm_sq x
  rw [Complex.normSq_apply,hx,e] at h
  have hi : x.im = 0 := by nlinarith
  exact Complex.ext e hi

theorem peak_lt (h : ∀ j, ‖z j‖ = 1) (hn : z ≠ 1) : peak z < peak (1 : J → ℂ) := by
  apply add_lt_add_left
  refine sum_lt_sum (fun i _ => add_le_add_left ((Complex.re_le_norm _).trans (h i).le) _) ?_
  obtain ⟨i,hi⟩ := Function.ne_iff.mp hn
  exact ⟨i,Finset.mem_univ i,add_lt_add_left (((Complex.re_le_norm _).trans (h i).le).lt_of_ne
    (fun e => hi (unique_re (h i) e))) _⟩

theorem angle_conj (t : ℝ) : conj (angle t) = angle (-t) := by
  simp [angle,← Complex.exp_conj]

omit [Fintype J] in
theorem orbit_conj (ω : J → ℝ) (t : ℝ) :
    (fun i => conj (orbit ω t i)) = orbit ω (-t) := by
  funext i
  simp only [orbit,angle_conj,mul_neg]

theorem cover (ω : J → ℝ) {q : ℝ} (hq : q < peak (1 : J → ℂ)) :
    ∃ T : Finset ℝ, ∀ t, ∃ a ∈ T, q < peak (orbit ω (t-a)) := by
  let U (a : ℝ) := {w : J → ℂ | q < peak (w * orbit ω (-a))}
  have op (a) : IsOpen (U a) :=
    isOpen_lt continuous_const ((peak_cont J).comp (continuous_id.mul continuous_const))
  have sub : joint ω ⊆ ⋃ a, U a := by
    intro x hx
    let V := {w : J → ℂ | q < peak (x * (fun i => conj (w i)))}
    have vo : IsOpen V := by
      have cc : Continuous (fun w : J → ℂ => fun i => conj (w i)) :=
        continuous_pi fun i => Complex.continuous_conj.comp (continuous_apply i)
      exact isOpen_lt continuous_const ((peak_cont J).comp (continuous_const.mul cc))
    have vx : x ∈ V := by
      have e : x * (fun i => conj (x i)) = 1 := by
        funext i
        simp [Complex.mul_conj',joint_norm hx]
      change q < peak (x * (fun i => conj (x i)))
      rwa [e]
    obtain ⟨_,e,⟨a,rfl⟩⟩ := mem_closure_iff.mp hx V vo vx
    apply Set.mem_iUnion.mpr
    refine ⟨a,?_⟩
    change q < peak (x * (fun i => conj (orbit ω a i))) at e
    rwa [orbit_conj] at e
  obtain ⟨T,ht⟩ := (joint_compact ω).elim_finite_subcover U op sub
  refine ⟨T,fun t => ?_⟩
  obtain ⟨a,ha,e⟩ := Set.mem_iUnion₂.mp (ht (orbit_mem ω t))
  exact ⟨a,ha,by rw [sub_eq_add_neg,orbit_add]; exact e⟩

end Unified.Phases
