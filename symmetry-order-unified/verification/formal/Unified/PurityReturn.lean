import Unified.PositiveStep
import SymmetryOrderLaw.StateSpace

/-! An isometry of a compact state body is onto. For the converse it is
enough to preserve the purity of all states, including midpoints. -/
noncomputable section
namespace Unified.Prehistory
open Matrix SymmetryOrderLaw Set Filter Topology
open scoped Matrix.Norms.Operator ComplexOrder InnerProductSpace

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [MetricSpace H]
  {D : Set E} {G : E →L[ℂ] E}

theorem metric_onto (compact : IsCompact D) (step : MapsTo G D D)
    (g : E → H) (cg : Continuous g) (inj : Function.Injective g)
    (equal : ∀ x ∈ D, ∀ y ∈ D, dist (g (G x)) (g (G y)) = dist (g x) (g y)) :
    D ⊆ G '' D := by
  have iter (m : ℕ) (x : E) (hx : x ∈ D) (y : E) (hy : y ∈ D) :
      dist (g ((G^m) x)) (g ((G^m) y)) = dist (g x) (g y) := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [pow_succ',ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,
        equal _ (steps step m hx) _ (steps step m hy),ih]
  intro x hx
  obtain ⟨z,_,n,inc,lim⟩ := compact.tendsto_subseq (x := fun m => (G^m) x)
    (fun m => steps step m hx)
  have close : g x ∈ closure (g '' (G '' D)) := by
    apply Metric.mem_closure_iff.mpr
    intro ε he
    obtain ⟨k,hk⟩ := Metric.cauchySeq_iff.mp ((cg.tendsto z).comp lim).cauchySeq ε he
    have near := hk k le_rfl (k+1) k.le_succ
    obtain ⟨m,hm⟩ := Nat.exists_eq_add_of_le (show n k + 1 ≤ n (k+1) from inc k.lt_succ_self)
    have e : n (k+1) = n k + (m+1) := by omega
    refine ⟨g ((G^(m+1)) x),⟨_,⟨_,steps step m hx,?_⟩,rfl⟩,?_⟩
    · rw [pow_succ',ContinuousLinearMap.mul_apply]
    · rw [← iter (n k) x hx _ (steps step (m+1) hx),← ContinuousLinearMap.mul_apply,← pow_add,← e]
      exact near
  rw [((compact.image G.continuous).image cg).isClosed.closure_eq] at close
  obtain ⟨y,hy,eq⟩ := close
  exact inj eq ▸ hy

theorem onto_deep {J : Type*} {p : J → E} (panel : ∀ j, p j ∈ D) (onto : D ⊆ G '' D) :
    Deep G D p := by
  have lift (x : E) (hx : x ∈ D) (n : ℕ) : x ∈ (G^n) '' D := by
    induction n generalizing x with
    | zero => exact ⟨x,hx,by simp⟩
    | succ n ih =>
      obtain ⟨y,hy,e⟩ := onto hx
      obtain ⟨z,hz,f⟩ := ih y hy
      exact ⟨z,hz,by rw [pow_succ',ContinuousLinearMap.mul_apply,f,e]⟩
  exact fun j n => subset_closure (lift _ (panel j) n)

variable {I : Type} [Fintype I] [DecidableEq I] {F : Mat I →L[ℂ] Mat I}

def Purity (F : Mat I →L[ℂ] Mat I) : Prop :=
  ∀ X ∈ states I, (trace ((F X)^2)).re = (trace (X^2)).re

theorem norm_purity {X : Mat I} (h : State X) :
    ‖toHS I X‖^2 = (trace (X^2)).re := by
  rw [← real_inner_self_eq_norm_sq,toHS_reading h.1.1,reading,pow_two]

theorem spectral_purity (step : MapsTo F (states I) (states I)) (iso : Isospectral F) :
    Purity F := by
  intro X hx
  obtain ⟨σ,e⟩ := iso (spectral_witness hx) (spectral_witness (step hx))
  rw [trace_moment (step hx).1.isHermitian,trace_moment hx.1.isHermitian,← e]
  exact (Equiv.sum_comp σ (fun i => (step hx).1.isHermitian.eigenvalues i ^ 2)).symm

theorem purity_onto (step : MapsTo F (states I) (states I)) (pure : Purity F) :
    states I ⊆ F '' states I := by
  apply metric_onto state_compact step (toHS I) (toHS I).continuous_of_finiteDimensional
    toHS_injective
  intro x hx y hy
  have eq (z : Mat I) (hz : z ∈ states I) : ‖toHS I (F z)‖^2 = ‖toHS I z‖^2 := by
    rw [norm_purity (step hz),norm_purity hz,pure z hz]
  have hm := eq _ (states_convex hx hy (a := (1/2:ℝ)) (b := 1/2)
    (by norm_num) (by norm_num) (by norm_num))
  rw [← smul_add,F.map_smul_of_tower,map_smul,map_smul,map_add,map_add,map_add,
    norm_smul,norm_smul,Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 1/2)] at hm
  rw [dist_eq_norm,dist_eq_norm,← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)]
  nlinarith [eq x hx,eq y hy,parallelogram_law_with_norm ℝ (toHS I x) (toHS I y),
    parallelogram_law_with_norm ℝ (toHS I (F x)) (toHS I (F y))]

end Unified.Prehistory
