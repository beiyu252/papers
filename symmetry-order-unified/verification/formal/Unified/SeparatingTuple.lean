import Unified.ProjectionBlocks

/-!
Choose one generic real combination of the finitely many frame coordinates.
Its limit distinguishes every block which is distinct along the samples.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart

variable {I : Type} [Fintype I] {a : ℝ} {p : Tuple I} {u : Ultrafilter ℝ}

theorem combine (x y : I → ℝ) :
    ∃ c : ℝ, c ≠ 0 ∧ ∀ i j, x i + c * y i = x j + c * y j → x i = x j ∧ y i = y j := by
  have h : ∀ᶠ c in 𝓝[≠] (0:ℝ), ∀ i j, x i ≠ x j → x i + c * y i ≠ x j + c * y j := by
    refine Filter.eventually_all.mpr fun i => Filter.eventually_all.mpr fun j =>
      Filter.eventually_all.mpr fun ne => ?_
    have ct : ContinuousAt (fun c : ℝ => (x i + c * y i) - (x j + c * y j)) 0 := by fun_prop
    have hn : x i + 0 * y i - (x j + 0 * y j) ≠ 0 := by simpa using sub_ne_zero.mpr ne
    exact ((ct.eventually_ne hn).filter_mono nhdsWithin_le_nhds).mono fun _ he =>
      sub_ne_zero.mp he
  obtain ⟨c,hc,nc⟩ := (h.and (show ∀ᶠ c in 𝓝[≠] (0:ℝ), c ≠ 0 from self_mem_nhdsWithin)).exists
  refine ⟨c,nc,fun i j eq => ?_⟩
  have hx := not_not.mp (fun ne => hc i j ne eq)
  rw [hx] at eq
  exact ⟨hx,mul_left_cancel₀ nc (add_left_cancel eq)⟩

theorem compress (s : Finset (Tuple I)) (x : Tuple I → I → ℝ)
    (he : ∀ v ∈ s, Expr p a v)
    (hx : ∀ v ∈ s, Tendsto v (u : Filter ℝ) (𝓝 (x v))) :
    ∃ q y, Expr p a q ∧ Tendsto q (u : Filter ℝ) (𝓝 y) ∧
      ∀ i j, y i = y j → ∀ v ∈ s, x v i = x v j := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨_,_,Expr.const (MeromorphicAt.const 0 a),tendsto_const_nhds,by simp⟩
  | @insert v s hv ih =>
    have hs (w) (hw : w ∈ s) : w ∈ insert v s := mem_insert_of_mem hw
    obtain ⟨q,y,hq,tq,eq⟩ := ih (fun w hw => he w (hs w hw)) (fun w hw => hx w (hs w hw))
    obtain ⟨c,_,hc⟩ := combine y (x v)
    refine ⟨_,(fun i => y i + c * x v i),hq.add ((he v (mem_insert_self _ _)).scale
      (MeromorphicAt.const c a)),?_,?_⟩
    · exact tendsto_pi_nhds.mpr fun i => (tendsto_pi_nhds.mp tq i).add
        (tendsto_const_nhds.mul (tendsto_pi_nhds.mp (hx v (mem_insert_self _ _)) i))
    · intro i j h w hw
      obtain ⟨hy,hv'⟩ := hc i j h
      rcases mem_insert.mp hw with rfl|hw
      · exact hv'
      · exact eq i j hy w hw

theorem separator (m : MomentAnalytic p) (hu : (u : Filter ℝ) ≤ 𝓝[≠] a) :
    ∃ q y, Expr p a q ∧ Tendsto q (u : Filter ℝ) (𝓝 y) ∧
      ∀ᶠ t in (u : Filter ℝ), ∀ i j, y i = y j → p t i = p t j := by
  obtain ⟨s,h,c⟩ := maximal m a
  obtain ⟨x,hx⟩ := h.limits hu
  obtain ⟨q,y,hq,tq,eq⟩ := compress s x h.expr hx
  exact ⟨q,y,hq,tq,(h.blocks c m hu hx).mono fun _ ht i j e => ht i j (eq i j e)⟩

end Unified.Splitting
