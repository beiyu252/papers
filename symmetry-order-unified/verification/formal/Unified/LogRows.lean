import Unified.ModeRigidity

/-!
A finite elimination argument. A subspace of coefficient rows closed under
coordinatewise differentiation is spanned by constant rows. We prove the
annihilator form needed here. The pivot is normalized before differentiating,
so both rows in the reduction have strictly smaller support.
-/
noncomputable section
namespace Unified.LogRows

open Finset

variable {K F : Type} [Field K] [Field F] [Algebra K F] {ι : Type} [Fintype ι]

def Rel (l : ι → F) (a : ι → K) : Prop :=
  ∃ u : K, algebraMap K F u = ∑ i, algebraMap K F (a i) * l i

theorem scale {a : ι → K} {l : ι → F} (ha : Rel l a) (b : K) : Rel l (b • a) := by
  obtain ⟨u,hu⟩ := ha
  exact ⟨b*u, by simp only [map_mul, hu, mul_sum, Pi.smul_apply, smul_eq_mul, mul_assoc]⟩

theorem sub {a b : ι → K} {l : ι → F} (ha : Rel l a) (hb : Rel l b) : Rel l (a-b) := by
  obtain ⟨u,hu⟩ := ha
  obtain ⟨v,hv⟩ := hb
  exact ⟨u-v, by simp only [map_sub,hu,hv,Pi.sub_apply, sub_mul,sum_sub_distrib]⟩

theorem eliminate (d : Derivation ℤ K K) (l : ι → F) (q : ι → K)
    (stable : ∀ a : ι → K, Rel l a → Rel l (fun i => d (a i)))
    (base : ∀ a : ι → K, Rel l a → (∀ i, d (a i) = 0) → ∑ i, a i * q i = 0)
    (s : Finset ι) (a : ι → K) (ha : Rel l a) (hs : ∀ i, a i ≠ 0 → i ∈ s) :
    ∑ i, a i * q i = 0 := by
  classical
  induction s using Finset.strongInductionOn generalizing a with
  | _ s ih =>
    by_cases az : ∀ j, a j = 0
    · simp [az]
    push Not at az
    obtain ⟨j,hj⟩ := az
    let b := (a j)⁻¹ • a
    have hb : Rel l b := scale ha _
    have bj : b j = 1 := inv_mul_cancel₀ hj
    have bs (i) (hi : b i ≠ 0) : i ∈ s :=
      hs i fun e => hi (by simp [b,e])
    suffices h : ∑ i, b i * q i = 0 by
      simp only [b,Pi.smul_apply,smul_eq_mul,mul_assoc,← mul_sum] at h
      exact (mul_eq_zero.mp h).resolve_left (inv_ne_zero hj)
    by_cases db : ∀ i, d (b i) = 0
    · exact base b hb db
    push Not at db
    obtain ⟨k,hk⟩ := db
    let v (i) := d (b i)
    have hv : Rel l v := stable b hb
    have vs (i) (hi : v i ≠ 0) : i ∈ s :=
      bs i fun e => hi (by simp [v,e])
    have vs' (i) (hi : v i ≠ 0) : i ∈ s.erase j := by
      refine mem_erase.mpr ⟨?_,vs i hi⟩
      rintro rfl
      exact hi (by simp [v,bj])
    have eq := ih _ (erase_ssubset (hs j hj)) v hv vs'
    let r := b k / v k
    have hkv : v k ≠ 0 := hk
    have ws (i) (hi : (b-r • v) i ≠ 0) : i ∈ s.erase k := by
      apply mem_erase.mpr
      constructor
      · rintro rfl
        exact hi (by simp [r,div_mul_cancel₀ _ hkv])
      · by_contra hn
        have bi := not_ne_iff.mp (mt (bs i) hn)
        have vi := not_ne_iff.mp (mt (vs i) hn)
        exact hi (by simp [bi,vi])
    have ans := ih _ (erase_ssubset (vs k hkv)) _ (sub hb (scale hv r)) ws
    simpa only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_mul, mul_assoc,
      sum_sub_distrib, ← mul_sum, eq, mul_zero, sub_zero] using ans

end Unified.LogRows
