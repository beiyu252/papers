import Unified.FinitePencil

/-! Galerkin models indexed by all finite sets of decisions. The ambient
algebra has neither a topology nor a separability assumption. -/
noncomputable section
namespace Unified.Pencil
open Set Cosmos Filter Topology

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) (S : Submodule ℝ A)

def fieldForms : Forms A where
  P := LinearMap.mk₂ ℝ (fun x y => ω.read (star x*y))
    (by intros; simp [add_mul]) (by intros; simp)
    (by intros; simp [mul_add]) (by intros; simp)
  Q := LinearMap.mk₂ ℝ (fun x y => η.read (y*star x))
    (by intros; simp [mul_add]) (by intros; simp)
    (by intros; simp [add_mul]) (by intros; simp)
  ps x y := by
    change ω.read (star x*y) = ω.read (star y*x)
    rw [← ω.realStar (star x*y),star_mul,star_star]
  qs x y := by
    change η.read (y*star x) = η.read (x*star y)
    rw [← η.realStar (y*star x),star_mul,star_star]
  pn x := ω.positive x
  qn x := by
    change 0 ≤ η.read (x*star x)
    rw [← opposite ω η]
    exact (quantum ω η).right x

theorem objective_eq (t : ℝ) (z : A) :
    objective (fieldForms ω η) 1 t z = risk (quantum ω η) t z := by
  rw [risk,opposite]
  rfl

theorem packet_cut (unit : (1:A) ∈ S) (J : Finset S) :
    ∃ L : Packet, ∀ t ∈ Ioo (0:ℝ) 1, bayes (quantum ω η) S t ≤ L.eval (value t) ∧
      ∀ z ∈ J, L.eval (value t) ≤ risk (quantum ω η) t z.val := by
  let u : S := ⟨1,unit⟩
  let U := Submodule.span ℝ (insert u (J : Set S))
  letI : FiniteDimensional ℝ U := FiniteDimensional.span_of_finite ℝ (J.finite_toSet.insert u)
  let e : U := ⟨u,Submodule.subset_span (mem_insert _ _)⟩
  let B := ((fieldForms ω η).restrict S).restrict U
  have p : B.P e e = 1 := by
    change ω.read (star (1:A)*1) = 1
    rw [star_one,one_mul,ω.unit]
  have q : B.Q e e = 1 := by
    change η.read (1*star (1:A)) = 1
    rw [star_one,one_mul,η.unit]
  obtain ⟨L,hL⟩ := finite_model B e p q
  have eq (z : U) (t : ℝ) :
      objective B e t z = risk (quantum ω η) t z.val.val := objective_eq ω η t _
  refine ⟨L,fun t ht => ⟨?_,fun z hz => ?_⟩⟩
  · obtain ⟨z,hz⟩ := (hL t ht).2
    exact (bayes_le (quantum ω η) ht z.val.property).trans_eq ((eq z t).symm.trans hz)
  · let y : U := ⟨z,Submodule.subset_span (mem_insert_of_mem _ hz)⟩
    exact ((hL t ht).1 y).trans_eq (eq y t)

omit [StarModule ℝ A] [StarRing A] in
theorem scalar_mem (unit : (1:A) ∈ S) : Scalars (S : Set A) := fun r => S.smul_mem r unit

theorem cut_limit (unit : (1:A) ∈ S) :
    ∃ F : Finset S → Packet, ∀ t ∈ Ioo (0:ℝ) 1,
      Tendsto (fun J => (F J).eval (value t)) atTop (𝓝 (bayes (quantum ω η) S t)) := by
  classical
  choose F hF using packet_cut ω η S unit
  refine ⟨F,fun t ht => tendsto_order.mpr ⟨fun a ha => ?_,fun b hb => ?_⟩⟩
  · exact Eventually.of_forall fun J => ha.trans_le (hF J t ht).1
  · obtain ⟨_,⟨x,hx,rfl⟩,lt⟩ := exists_lt_of_csInf_lt
      ((inhabited (normalized ω η (scalar_mem S unit))).image (risk (quantum ω η) t)) hb
    let y : S := ⟨x,hx⟩
    filter_upwards [eventually_ge_atTop ({y} : Finset S)] with J h
    exact ((hF J t ht).2 y (h (Finset.mem_singleton_self _))).trans_lt lt

end Unified.Pencil
