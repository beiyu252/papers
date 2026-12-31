import Unified.LogSection

/-!
A logarithm can be continued on a convex open neighborhood of every
radial segment. The neighborhood may have to shrink after adjoining
a chart. Convexity keeps all comparison domains connected.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Set Metric BranchModel

def Tube (p : Curve) (Z : ℂ → ℂ) (U : Set ℂ) (a b x : ℂ) : Prop :=
  ∃ V L, IsOpen V ∧ Convex ℝ V ∧ V ⊆ U ∧ a ∈ V ∧ x ∈ V ∧ LogSection p Z V L ∧ L a = b

variable {p : Curve} {Z : ℂ → ℂ} {U V W : Set ℂ} {a b : ℂ}

theorem thicken (F : ℝ →ᵃ[ℝ] ℂ) {t s : ℝ} (hs : 0 ≤ s)
    (vo : IsOpen V) (vc : Convex ℝ V) (v₀ : F 0 ∈ V) (vt : F t ∈ V)
    (wo : IsOpen W) (wc : Convex ℝ W) (wt : F t ∈ W) (ws : F s ∈ W) :
    ∃ Y, IsOpen Y ∧ Convex ℝ Y ∧ Y ⊆ V ∪ W ∧ F 0 ∈ Y ∧ F s ∈ Y := by
  let K := F '' Icc 0 s
  have hk : IsCompact K := isCompact_Icc.image F.continuous_of_finiteDimensional
  have cv : Convex ℝ K := (convex_Icc _ _).affine_image F
  have sub : K ⊆ V ∪ W := by
    rintro _ ⟨u,hu,rfl⟩
    rcases le_total u t with h|h
    · exact Or.inl ((vc.affine_preimage F).segment_subset (x := 0) (y := t)
        v₀ vt (Icc_subset_segment ⟨hu.1,h⟩))
    · exact Or.inr ((wc.affine_preimage F).segment_subset (x := t) (y := s)
        wt ws (Icc_subset_segment ⟨h,hu.2⟩))
  obtain ⟨δ,hδ,h⟩ := hk.exists_thickening_subset_open (vo.union wo) sub
  exact ⟨_,isOpen_thickening,cv.thickening δ,h,
    self_subset_thickening hδ _ ⟨0,left_mem_Icc.mpr hs,rfl⟩,
    self_subset_thickening hδ _ ⟨s,right_mem_Icc.mpr hs,rfl⟩⟩

theorem slide (an : AnalyticOnNhd ℂ Z U) (hr : ∀ s ∈ U, Regular p (Z s))
    (wo : IsOpen W) (wc : Convex ℝ W) (wu : W ⊆ U) (ext : LocalLift p Z W)
    (F : ℝ →ᵃ[ℝ] ℂ) {t s : ℝ} (hs : 0 ≤ s) (wt : F t ∈ W) (ws : F s ∈ W)
    (h : Tube p Z U (F 0) b (F t)) : Tube p Z U (F 0) b (F s) := by
  obtain ⟨V,L,vo,vc,vu,v₀,vt,l,e⟩ := h
  obtain ⟨M,m,eq⟩ := ext _ wt _ (l.root _ vt)
  have h := (l.shrink (inter_subset_left (t := W))).common
    (m.shrink inter_subset_right) (vo.inter wo) (vc.inter wc).isPreconnected
    ⟨vt,wt⟩ (hr _ (wu wt)) (an _ (wu wt)).continuousAt eq.symm
  obtain ⟨N,n,vl⟩ := l.paste m vo wo h
  obtain ⟨Y,yo,yc,ys,y₀,ys'⟩ := thicken F hs vo vc v₀ vt wo wc wt ws
  exact ⟨Y,N,yo,yc,ys.trans (union_subset vu wu),y₀,ys',n.shrink ys,(vl v₀).trans e⟩

theorem radial (ho : IsOpen U) (hc : Convex ℝ U) (ha : a ∈ U)
    (an : AnalyticOnNhd ℂ Z U) (hr : ∀ s ∈ U, Regular p (Z s))
    (hb : atPoint p (Z a) (Complex.exp b) = 0) (x : ℂ) (hx : x ∈ U) :
    Tube p Z U a b x := by
  let F : ℝ →ᵃ[ℝ] ℂ := AffineMap.lineMap a x
  have h0 : F 0 = a := AffineMap.lineMap_apply_zero _ _
  have h1 : F 1 = x := AffineMap.lineMap_apply_one _ _
  have sub : Icc 0 1 ⊆ F ⁻¹' U :=
    Icc_subset_segment.trans ((hc.affine_preimage F).segment_subset
      (show F 0 ∈ U by rwa [h0]) (show F 1 ∈ U by rwa [h1]))
  let Q (t : ℝ) := Tube p Z U (F 0) b (F t)
  have init : Q 0 := by
    obtain ⟨W,wo,wc,wa,wu,l⟩ := uniform ho ha an hr
    obtain ⟨L,hL,e⟩ := l _ wa _ hb
    unfold Q
    rw [h0]
    exact ⟨_,_,wo,wc,wu,wa,wa,hL,e⟩
  have localEq (t) (ht : t ∈ Icc (0:ℝ) 1) : ∀ᶠ s in 𝓝[Icc (0:ℝ) 1] t, Q t ↔ Q s := by
    obtain ⟨W,wo,wc,wt,wu,l⟩ := uniform ho (sub ht) an hr
    have mem : ∀ᶠ s in 𝓝 t, F s ∈ W :=
      F.continuous_of_finiteDimensional.continuousAt.preimage_mem_nhds (wo.mem_nhds wt)
    filter_upwards [mem.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with s ws hs
    exact ⟨slide an hr wo wc wu l F hs.1 wt ws,slide an hr wo wc wu l F ht.1 ws wt⟩
  have reach : Q 1 :=
    (isPreconnected_Icc.induction₂ (fun t s => Q t ↔ Q s) localEq
      (fun _ _ _ _ _ _ h e => h.trans e) (fun _ _ _ _ h => h.symm)
      (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)).mp init
  simpa only [Q,h0,h1] using reach

end Unified.Monodromy
