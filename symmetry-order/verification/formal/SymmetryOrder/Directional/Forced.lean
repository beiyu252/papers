import SymmetryOrder.Directional.Laboratory

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

open Filter Topology

/-!
# Matter compatible with static biaxial lengths

Here positive dust density is a consequence of the static geometry
and the specified field content. It is not a premise of the balance.
-/

theorem static_sources {x y h Λ L E B k j : ℝ} (rel : h*y = 2*x^2)
    (e : ric 0 0 y h 0 0 k j = sourceRicci Λ L E B) :
    L = 2*y^2 ∧ rho E B = 2*(x^2-y^2) ∧ Λ = 2*x^2-y^2 := by
  obtain ⟨a,b,c⟩ := (field_equations _ _ _ _ _ _ _ _ _ _ _ _ _ rel).mp e
  unfold error residual at a
  unfold accelU dU at b
  unfold accelV dV at c
  exact ⟨by linarith,by linarith,by linarith⟩

namespace Laboratory

variable {Ω : Type*} [MeasurableSpace Ω] {J : Set ℝ} (M : Laboratory Ω J)

theorem forced (x : Ω) {a b : ℝ}
    (fixed : ∀ t ∈ J, (M.path x).a t = a ∧ (M.path x).b t = b) (t : J) :
    let v := M.path x
    let y := Hopf.twist a b
    M.L x t = 2*y^2 ∧ v.light t = 2*((1/a)^2-y^2) ∧
    M.Λ = 2*(1/a)^2-y^2 ∧ 0 < M.L x t ∧ b ≤ a := by
  let v := M.path x
  have h := M.field x t t.property
  have hu : v.U =ᶠ[𝓝 (t:ℝ)] fun _ => 0 :=
    (eventually_mem_set.mpr (M.interior.mem_nhds t.property)).mono fun s hs =>
      (M.rest fixed ⟨s,hs⟩).1
  have hv : v.V =ᶠ[𝓝 (t:ℝ)] fun _ => 0 :=
    (eventually_mem_set.mpr (M.interior.mem_nhds t.property)).mono fun s hs =>
      (M.rest fixed ⟨s,hs⟩).2
  have du : D (M.N t) v.U t = 0 := by rw [D,hu.deriv_eq,deriv_const,zero_div]
  have dv : D (M.N t) v.V t = 0 := by rw [D,hv.deriv_eq,deriv_const,zero_div]
  obtain ⟨au,bu⟩ := fixed t t.property
  have ha : 0 < a := h.ah.trans_eq au
  have hb : 0 < b := h.bh.trans_eq bu
  have rel : H v.b t * v.y t = 2 * (1/a)^2 := by
    unfold H Path.y Y Hopf.twist v
    rw [au,bu]
    field_simp
  have g := h.geometry
  rw [hu.eq_of_nhds,hv.eq_of_nhds,du,dv] at g
  obtain ⟨l,r,u⟩ := static_sources rel g
  have hy : v.y t = Hopf.twist a b := by unfold Path.y Y v; rw [au,bu]
  rw [hy] at l r u
  have hn : 0 < Hopf.twist a b := by unfold Hopf.twist; positivity
  refine ⟨l,r,u,by rw [l]; positivity,?_⟩
  have hr : 0 ≤ rho (v.E t) (v.B t) := by unfold rho; positivity
  have ht : Hopf.twist a b ≤ 1/a := by
    nlinarith [show 0 < 1/a by positivity]
  unfold Hopf.twist at ht
  field_simp at ht
  exact ht

end Laboratory

end SymmetryOrder.Directional.Berger.Matter
