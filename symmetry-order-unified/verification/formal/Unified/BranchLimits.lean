import Unified.PunctureUnit

/-!
A root selector for the power map need not be continuous on a slit.
Its norm nevertheless tends to zero. Each product has a limit on
the original logarithmic parameter and the symmetric polynomial
therefore has a finite limit in the original punctured coordinate.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Metric LogPeriods Finset BranchModel

def pickRoot (q : ℕ) (z : ℂ) := Complex.exp (Complex.log z / q)

theorem pickRoot_limit {q : ℕ} (hq : 0 < q) :
    Tendsto (pickRoot q) (𝓝[≠] (0:ℂ)) (𝓝[≠] 0) := by
  have nq : (q:ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hq.ne'
  refine tendsto_nhdsWithin_iff.mpr ⟨Metric.tendsto_nhds.mpr ?_,
    Eventually.of_forall (fun _ => Complex.exp_ne_zero _)⟩
  intro ε he
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (ball_mem_nhds (0:ℂ) (pow_pos he q))] with z hz h
  have e : pickRoot q z ^ q = z := by
    unfold pickRoot
    rw [← Complex.exp_nat_mul,mul_div_cancel₀ _ nq,Complex.exp_log (show z ≠ 0 from hz)]
  rw [mem_ball,dist_zero_right] at h
  rw [dist_zero_right]
  exact lt_of_pow_lt_pow_left₀ q he.le (by rwa [← norm_pow,e])

theorem selected_log (r : ℝ) : ∀ᶠ z in 𝓝[≠] (0:ℂ), Complex.log z ∈ half r := by
  simpa only [Nat.cast_one,one_mul] using log_small (q := 1) one_pos r

theorem from_cover {r : ℝ} {q : ℕ} {H g : ℂ → ℂ} (hq : 0 < q)
    (rep : Repeats r q H) (hg : AnalyticAt ℂ g 0)
    (eq : descend q (Complex.exp ∘ H) =ᶠ[𝓝[≠] 0] g) :
    Tendsto (fun z => Complex.exp (H (Complex.log z))) (𝓝[≠] (0:ℂ)) (𝓝 (g 0)) := by
  have h := (hg.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).comp (pickRoot_limit hq)
  apply h.congr'
  filter_upwards [(pickRoot_limit hq).eventually eq,selected_log r] with z ez hz
  have e : (q:ℂ) * (Complex.log z / q) = Complex.log z :=
    mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hq.ne')
  have rep' : Repeats r q (Complex.exp ∘ H) := fun s h => congrArg Complex.exp (rep s h)
  have a := rep'.on_exp (Complex.log z / q) (by rwa [e])
  rw [e] at a
  exact ez.symm.trans a

variable {I : Type} [Fintype I] {P : I → Curve} {a : ℂ} {b : I → ℂ}
    {k : I → ℤ} {A : ℂ → ℂ}

theorem puncture_limit (o : Origin P a b) (hk : Annihilates P a b k)
    (ma : MeromorphicAt A 0)
    (reg : ∀ᶠ z in 𝓝[≠] (0:ℂ), AnalyticAt ℂ A z ∧ Reg P (A z)) (v : ℂ) :
    ∃ u : ℂ, Tendsto (atValue P a b k v ∘ A) (𝓝[≠] (0:ℂ)) (𝓝 u) := by
  obtain ⟨r,hr⟩ := small_exp reg
  have R : Region P (A ∘ Complex.exp) (half r) :=
    ⟨half_open r,half_convex r,fun _ h => (hr _ h).1.comp analyticAt_cexp,fun _ h => (hr _ h).2⟩
  obtain ⟨L,f⟩ := R.frame o (half_point r)
  have lim (j) : ∃ l : ℂ, Tendsto (fun z => Complex.exp (height k (L j) (Complex.log z)))
      (𝓝[≠] (0:ℂ)) (𝓝 l) := by
    obtain ⟨q,hq,rep,_,g,hg,_,eq⟩ := covered_unit o hk ma R (f.sec j)
      (fun _ h => f.reached R o (half_point r) h j)
    exact ⟨_,from_cover hq rep hg eq⟩
  choose u hu using lim
  refine ⟨∏ j, (v-u j),?_⟩
  have c := tendsto_finset_prod univ fun j _ => (tendsto_const_nhds (x := v)).sub (hu j)
  apply c.congr'
  filter_upwards [selected_log r,self_mem_nhdsWithin] with z hz nz
  have e := f.formula o R (half_point r) hz k v
  rw [Function.comp_apply,Complex.exp_log (show z ≠ 0 from nz)] at e
  exact e.symm

end Unified.Monodromy
