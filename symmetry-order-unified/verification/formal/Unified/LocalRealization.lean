import Unified.LocalSystem
import Unified.HiddenRigidity
import Unified.WindowSamples

/-! Local finite translation rank yields a global analytic linear
observation agreeing with A on a neighborhood of the chosen point. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

open SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {B C : ℝ → Mat I} {l r c d : ℝ}

def Model (B : ℝ → Mat I) : Prop :=
  ∃ (n : ℕ) (M : End ℝ (Fin n → Mat I)) (v : Fin n → Mat I)
    (b : (Fin n → Mat I) →ₗ[ℝ] Mat I), B = output M v b

def FiniteAt (B : ℝ → Mat I) (J : Set ℝ) (a : ℝ) : Prop :=
  ∃ l r c d, a ∈ Ioo l r ∧ (0:ℝ) ∈ Ioo c d ∧
    (∀ t ∈ Ioo l r, ∀ h ∈ Ioo c d, t+h ∈ J) ∧
    FiniteDimensional ℝ (translates B (Ioo l r) (Ioo c d))

theorem Model.regular (m : Model B) : ∀ t, AnalyticAt ℝ B t := by
  obtain ⟨n,M,v,b,rfl⟩ := m
  exact analytic M v b

theorem coordinates {M : E →ₗ[ℝ] E} {x : ℝ → E}
    (d : ∀ t ∈ Ioo l r, HasDerivAt x (M (x t)) t) (ha : a ∈ Ioo l r) :
    ∃ v, EqOn x (fun t => run M t v) (Ioo l r) := by
  refine ⟨run M (-a) (x a),?_⟩
  apply ODE_solution_unique_of_mem_Ioo (v := fun _ => (M : E → E)) (s := fun _ => univ)
    (fun _ _ => M.toContinuousLinearMap.lipschitz.lipschitzOnWith) ha
  · exact fun t ht => ⟨d t ht,mem_univ _⟩
  · exact fun t _ => ⟨differential M _ t,mem_univ _⟩
  · rw [← compose,add_neg_cancel,start]

theorem local_model (oj : IsOpen J) (cb : ContinuousOn B J) (f : FiniteAt B J a) :
    ∃ C, Model C ∧ B =ᶠ[𝓝 a] C := by
  obtain ⟨l,r,c,d,ha,h0,inc,fd⟩ := f
  obtain ⟨n,M,x,b,dx,eq⟩ :=
    local_system oj isOpen_Ioo isOpen_Ioo ordConnected_Ioo h0 cb inc fd
  obtain ⟨v,hv⟩ := coordinates dx ha
  exact ⟨output M v b,⟨n,M,v,b,rfl⟩,Filter.eventuallyEq_of_mem (isOpen_Ioo.mem_nhds ha)
    (fun t ht => (eq ht).trans (congrArg b (hv ht)))⟩

theorem Model.rigid [DecidableEq I] (m : Model B) {S : Set ℝ} (hs : Accumulates S)
    (h : ∀ t ∈ S, Reading (B t) c) :
    (∀ t, Reading (B t) c) ∧ Rigid B := by
  obtain ⟨n,M,v,b,rfl⟩ := m
  exact rigidity hs h

end Unified.Realization
