import Unified.MeromorphicRoots
import Unified.LogOrder

/-!
On the power cover, all roots are meromorphic and the product has
a single-valued logarithm. It therefore extends as a holomorphic unit.
The local coordinate is arbitrary, so inversion at infinity is included.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology BranchModel LogPeriods Finset

variable {A : ℂ → ℂ} {r : ℝ} {q : ℕ}

theorem root_after_power {p : Curve} {M : ℂ → ℂ} (ma : MeromorphicAt A 0)
    (hr : ∀ s ∈ half r, Regular p (A (Complex.exp s)))
    (sec : LogSection p (A ∘ Complex.exp) (half r) M)
    (hq : 0 < q) (rep : Repeats r q (Complex.exp ∘ M)) :
    MeromorphicAt (descend q (Complex.exp ∘ M)) 0 := by
  have h : MeromorphicAt (A ∘ (fun v => v ^ q)) 0 := by
    apply MeromorphicAt.comp_analyticAt _ (analyticAt_id.fun_pow q)
    simpa only [id,zero_pow hq.ne'] using ma
  refine algebraic_pole (p := p) h ?_ (rep.holomorphic hq
    (fun _ hs => (sec.hol _ hs).cexp))
  filter_upwards [log_small hq r,self_mem_nhdsWithin] with v hv nv
  have e : Complex.exp ((q:ℂ) * Complex.log v) = v ^ q := by
    rw [Complex.exp_nat_mul,Complex.exp_log (show v ≠ 0 from nv)]
  have g := hr _ hv
  have w := sec.root _ hv
  simp only [Function.comp_apply,e] at g w
  exact ⟨g,w⟩

theorem unit_after_power {H : ℂ → ℂ} (hq : 0 < q)
    (an : AnalyticOnNhd ℂ H (half r)) (rep : Repeats r q H)
    (hm : MeromorphicAt (descend q (Complex.exp ∘ H)) 0) :
    meromorphicOrderAt (descend q (Complex.exp ∘ H)) 0 = 0 ∧
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧ g 0 ≠ 0 ∧ descend q (Complex.exp ∘ H) =ᶠ[𝓝[≠] 0] g := by
  have hn := (meromorphicOrderAt_ne_top_iff_eventually_ne_zero hm).mpr
    (Eventually.of_forall fun _ => Complex.exp_ne_zero _)
  obtain ⟨g,hg,h0,eq⟩ := (meromorphicOrderAt_ne_top_iff hm).mp hn
  simp only [sub_zero,smul_eq_mul] at eq
  have hz := order_zero hq an rep hg h0 eq
  rw [hz] at eq
  simp only [zpow_zero,one_mul] at eq
  refine ⟨?_,g,hg,h0,eq⟩
  exact (meromorphicOrderAt_eq_int_iff hm).mpr ⟨g,hg,h0,by simpa using eq⟩

variable {I : Type} [Fintype I] {P : I → Curve} {a : ℂ} {b : I → ℂ}
    {L : I → ℂ → ℂ} {k : I → ℤ}

theorem covered_unit (o : Origin P a b) (hk : Annihilates P a b k)
    (ma : MeromorphicAt A 0) (u : Region P (A ∘ Complex.exp) (half r))
    (sec : ∀ i, LogSection (P i) (A ∘ Complex.exp) (half r) (L i))
    (reach : ∀ s ∈ half r, Chain P a b (A (Complex.exp s)) (logs L s)) :
    ∃ q : ℕ, 0 < q ∧ Repeats r q (height k L) ∧
      meromorphicOrderAt (descend q (Complex.exp ∘ height k L)) 0 = 0 ∧
      ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧ g 0 ≠ 0 ∧
        descend q (Complex.exp ∘ height k L) =ᶠ[𝓝[≠] 0] g := by
  obtain ⟨q,pos,rep⟩ := first_return o u sec reach
  have h := height_repeats hk reach rep
  refine ⟨q,pos,h,unit_after_power pos
    (fun _ hs => height_hol k (fun i => (sec i).hol _ hs)) h ?_⟩
  have poles (i) := root_after_power ma (fun _ hs => u.reg _ hs i) (sec i) pos (rep i)
  have e : descend q (Complex.exp ∘ height k L) =
      fun v => ∏ i, descend q (Complex.exp ∘ L i) v ^ k i :=
    funext fun _ => (exponential _ _ _).symm
  rw [e]
  exact MeromorphicAt.fun_prod (fun i => (poles i).fun_zpow (k i))

end Unified.Monodromy
