import SymmetryOrderLaw.Witness
import SymmetryOrderLaw.FullRank
import SymmetryOrderLaw.Equivalence

/-!
The analytic plane is a concrete family satisfying the *same* complete
history assumptions as the operational theorem, including mixing and U.
The controller and the lattice of complete units are treated in the paper.
-/

namespace SymmetryOrderLaw.Ellipse

open Matrix Real
open scoped Matrix.Norms.Operator ComplexOrder

noncomputable section

abbrev Bit := Mat (Fin 2)

def path (u : Point) (t : ℝ) := qubit (step t u)

def paths : Set (ℝ → Bit) := {γ | ∃ u, energy u ≤ 1 ∧ γ = path u}

theorem plane_valid : ∀ X ∈ actualPlane, State X := by
  rintro _ ⟨u,h,rfl⟩
  refine ⟨?_,by rw [trace_one, Complex.one_re]⟩
  let r := √(radiusSq u)
  have hr : radiusSq u = r^2 := (Real.sq_sqrt (by unfold radiusSq; positivity)).symm
  have hl : radiusSq u ≤ energy u := by
    unfold radiusSq energy
    nlinarith [sq_nonneg u.2]
  have hsq : r^2 ≤ 1 := hr ▸ hl.trans h
  have h1 : 0 ≤ (1+r)/2 := by unfold r; positivity
  have h2 : 0 ≤ (1-r)/2 := by nlinarith
  rw [(hermitian u).posSemidef_iff_eigenvalues_nonneg]
  intro i
  rcases unordered_pair _ hr with ⟨a,b⟩ | ⟨b,a⟩ <;> fin_cases i <;>
    simp [a,b,h1,h2]

theorem energy_mix (u v : Point) (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a+b=1) (hu : energy u ≤ 1) (hv : energy v ≤ 1) :
    energy (a • u + b • v) ≤ 1 := by
  have e : energy (a • u + b • v) + a*b*energy (u-v) =
      (a+b)*(a*energy u+b*energy v) := by
    simp only [energy,Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,
      Prod.fst_sub,Prod.snd_sub,smul_eq_mul]
    ring
  have hp : 0 ≤ energy (u-v) := by unfold energy; positivity
  rw [hab,one_mul] at e
  nlinarith [mul_nonneg (mul_nonneg ha hb) hp, mul_le_of_le_one_right ha hu,
    mul_le_of_le_one_right hb hv]

theorem paths_convex : Convex ℝ paths := by
  rintro _ ⟨u,hu,rfl⟩ _ ⟨v,hv,rfl⟩ a b ha hb hab
  refine ⟨_,energy_mix u v a b ha hb hab hu hv,?_⟩
  have h : b = 1-a := by linarith
  subst b
  funext t
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [path, qubit, step, Complex.real_smul] <;> ring

theorem path_regular (u : Point) : Differentiable ℝ (path u) := by
  let M : Bit := !![0, (1/2:ℂ); (1/2:ℂ), 0]
  let N : Bit := !![(1/2:ℂ), 0; 0, (-1/2:ℂ)]
  have h : path u = fun t => mixed + (step t u).1 • M + (step t u).2 • N := by
    funext t
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [path,mixed,qubit,M,N,Complex.real_smul] <;> ring
  rw [h]
  have dx : Differentiable ℝ (fun t => (step t u).1) := by
    change Differentiable ℝ (fun t : ℝ => u.1 * cos (π*t/2) + 3*u.2 * sin (π*t/2))
    fun_prop
  have dz : Differentiable ℝ (fun t => (step t u).2) := by
    change Differentiable ℝ (fun t : ℝ => u.2 * cos (π*t/2) - u.1 * sin (π*t/2) / 3)
    fun_prop
  exact (differentiable_const _ |>.add (dx.smul (differentiable_const _))).add
    (dz.smul (differentiable_const _))

theorem qubit_injective : Function.Injective qubit := by
  intro u v e
  have hx := congrArg (reading (qubit (1,0))) e
  have hz := congrArg (reading (qubit (0,1))) e
  rw [bloch_reading,bloch_reading] at hx hz
  exact Prod.ext (by linarith) (by linarith)

theorem path_shift (u : Point) (t : ℝ) :
    (fun s => path u (s+t)) = path (step t u) := by
  funext s
  rw [path, step_add, path]

theorem path_velocity (u : Point) (t : ℝ) :
    deriv (path u) t = deriv (path (step t u)) 0 := by
  have h : HasDerivAt (fun s : ℝ => s+t) 1 0 := (hasDerivAt_id' 0).add_const t
  have h' := ((path_regular u (0+t)).hasDerivAt.scomp 0 h).deriv
  rw [← path_shift]
  simpa only [Function.comp_def, zero_add, one_smul] using h'.symm

theorem plane_history : HistoryData paths actualPlane := by
  refine ⟨?_,plane_valid,?_,?_,paths_convex,?_⟩
  · rintro _ ⟨u,_,rfl⟩
    exact path_regular u
  · rintro _ ⟨u,h,rfl⟩ t
    exact ⟨step t u,by rw [energy_fixed]; exact h,rfl⟩
  · rintro _ ⟨u,h,rfl⟩
    exact ⟨path u,⟨u,h,rfl⟩,by rw [path,step_zero]⟩
  · rintro _ ⟨u,_,rfl⟩ _ ⟨v,_,rfl⟩ t s he
    have e : step t u = step s v := qubit_injective he
    rw [path_velocity u t,path_velocity v s,e]

theorem plane_nonempty : (fun t => qubit (orbit t)) ∈ paths :=
  ⟨(0,1/4),by norm_num [energy],rfl⟩

theorem plane_never_certain (X : Bit) (h : X ∈ actualPlane) :
    0 < reading (qubit normal) X ∧ reading (qubit normal) X < 1 := by
  obtain ⟨u,h,rfl⟩ := h
  rw [frozen_reading]
  exact no_certain_outcome u h

theorem plane_not_isospectral :
    ¬ SpectrallyConstant (fun t => qubit (orbit t)) (fun t => hermitian (orbit t)) := by
  intro h
  have e := all_statistics (powers_of_multiplicity _ _ (h 1 0))
    (fun x => -(x * Real.log x) / Real.log 2)
  exact actual_entropy_drop.ne e

/-- Nonvacuity of the history hypotheses together with a strict increase. -/
theorem plane_counterexample :
    HistoryData paths actualPlane ∧
    (fun t => qubit (orbit t)) ∈ paths ∧
    (∀ t, (qubit (orbit t)).PosDef) ∧
    (∀ t, MomentMatch (qubit (orbit t)) mixed) ∧
    (¬ SpectrallyConstant (fun t => qubit (orbit t)) (fun t => hermitian (orbit t))) ∧
    symmetricInfo mixed_herm + orderedInfo (hermitian (orbit 0)) mixed_herm <
      symmetricInfo mixed_herm + orderedInfo (hermitian (orbit 1)) mixed_herm :=
  ⟨plane_history,plane_nonempty,physical_matrix,fun _ => signal_twirl _,
    plane_not_isospectral,strict_twirl_gain⟩

theorem minimum_not_approximable : ¬ MinimumApprox actualPlane := by
  intro low
  have e := law_from_full_rank plane_history plane_nonempty
    ⟨_,orbit_mem 0,physical_matrix 0⟩ low
    (fun _ => mixed_herm) (fun _ => signal_twirl _)
  exact plane_not_isospectral e.1

end

end SymmetryOrderLaw.Ellipse
