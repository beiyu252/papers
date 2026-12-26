import SymmetryOrder.Rate.Margin

noncomputable section

namespace SymmetryOrder.Rate.Margin

/-!
# Split the positive extension into normalized tests

The extension vanishes on a subspace of translations. Its two
coordinate restrictions thus give two positive linear functionals
which agree on the observed subspace and separate a hidden score.
-/

variable {V : Type*} [AddCommGroup V] [Module ℝ V]
  {C : ConvexCone ℝ V} {e a : V} {U : Submodule ℝ V} {r : ℝ}

theorem shifts (ord : UnitOrder C e) {f : V × V →ₗ[ℝ] ℝ} (hu : f (e,e) = 1)
    (hf : ∀ z ∈ constraint C e a U r, 0 ≤ f z)
    (t : ℝ) {b : V} (hb : b ∈ U) :
    f (t • a - b,-(t • a - b)) = -(t*r) := by
  let z := -(t • a - b,-(t • a - b)) - (t*r) • (e,e)
  have hp : z ∈ constraint C e a U r := by
    refine ⟨t,b,hb,?_,?_⟩
    all_goals simp only [z,Prod.fst_neg,Prod.snd_neg,Prod.fst_sub,Prod.snd_sub,Prod.smul_fst,Prod.smul_snd]
    all_goals convert ord.zero using 1
    all_goals module
  have hm : -z ∈ constraint C e a U r := by
    refine ⟨-t,-b,U.neg_mem hb,?_,?_⟩
    all_goals simp only [z,Prod.fst_neg,Prod.snd_neg,Prod.fst_sub,Prod.snd_sub,
      Prod.smul_fst,Prod.smul_snd]
    all_goals convert ord.zero using 1
    all_goals module
  have hz := hf z hp
  have hn := hf (-z) hm
  simp only [z,map_neg,map_sub,map_smul,hu,smul_eq_mul,mul_one] at hn hz
  linarith

theorem dual (ord : UnitOrder C e) (he : e ∈ U) (hr : 0 ≤ r)
    (bound : ∀ b ∈ U, ∀ s, window C e (a-b) s → r ≤ s) :
    ∃ p q : V →ₗ[ℝ] ℝ, p e = 1 ∧ q e = 1 ∧ (∀ z ∈ C, 0 ≤ p z ∧ 0 ≤ q z) ∧
      (∀ b ∈ U, p b = q b) ∧ p a - q a = 2*r := by
  obtain ⟨f,hu,hf⟩ := witness ord hr bound
  let p : V →ₗ[ℝ] ℝ := (2:ℝ) • (f.comp (LinearMap.inr ℝ V V))
  let q : V →ₗ[ℝ] ℝ := (2:ℝ) • (f.comp (LinearMap.inl ℝ V V))
  have sub (x : V) : p x - q x = -2*f (x,-x) := by
    change 2*f (0,x) - 2*f (x,0) = _
    rw [show (x,-x) = (x,0)-(0,x) by simp,map_sub]
    ring
  have same : ∀ b ∈ U, p b = q b := by
    intro b hb
    have h := shifts ord hu hf 0 (U.neg_mem hb)
    simp only [zero_smul,zero_sub,neg_neg,zero_mul,neg_zero] at h
    exact sub_eq_zero.mp (by rw [sub,h,mul_zero])
  have unit : p e = 1 := by
    have x : p e + q e = 2 := by
      change 2*f (0,e) + 2*f (e,0) = _
      rw [← mul_add,← map_add,show (0,e)+(e,0)=(e,e) by simp,hu,mul_one]
    linarith [same _ he]
  refine ⟨p,q,unit,(same _ he).symm.trans unit,?_,same,?_⟩
  · intro x hx
    exact ⟨mul_nonneg (by norm_num : (0:ℝ) ≤ 2) (hf (0,x) (embedded _ _ _ _ _ ord.zero hx)),
      mul_nonneg (by norm_num : (0:ℝ) ≤ 2) (hf (x,0) (embedded _ _ _ _ _ hx ord.zero))⟩
  · have h := shifts ord hu hf 1 U.zero_mem
    simp only [one_smul,sub_zero,one_mul] at h
    rw [sub,h]
    ring

end SymmetryOrder.Rate.Margin
