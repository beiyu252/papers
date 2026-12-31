import Unified.LogRows

/-!
Logarithms need not belong to the algebraic function field K. They are
placed in F. Only the derivatives and the entropy combination lie in K.
The conclusion is an identity, before any ordering or positivity is used.
-/
noncomputable section
namespace Unified.LogRows

open Finset IntermediateField Directions

variable {C K F : Type} [Field C] [Field K] [Field F] [Algebra K F]
  {ι : Type} [Fintype ι]
  {d : Derivation ℤ K K} {D : Derivation ℤ F F} {l : ι → F} {q : ι → K}

theorem differentiate (comm : ∀ z, D (algebraMap K F z) = algebraMap K F (d z))
    (dl : ∀ i, D (l i) = algebraMap K F (q i))
    {u : K} {a : ι → K} (hu : algebraMap K F u = ∑ i, algebraMap K F (a i) * l i) :
    algebraMap K F (d u - ∑ i, a i * q i) = ∑ i, algebraMap K F (d (a i)) * l i := by
  rw [map_sub, ← comm, hu, map_sum, map_sum, sub_eq_iff_eq_add, ← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  rw [D.leibniz,comm,dl,smul_eq_mul,smul_eq_mul,map_mul]
  ring

theorem closed (comm : ∀ z, D (algebraMap K F z) = algebraMap K F (d z))
    (dl : ∀ i, D (l i) = algebraMap K F (q i))
    (a : ι → K) (ha : Rel l a) : Rel l (fun i => d (a i)) := by
  obtain ⟨u,hu⟩ := ha
  exact ⟨_,differentiate comm dl hu⟩

variable [Algebra C K] [CharZero C]

theorem annihilate (comm : ∀ z, D (algebraMap K F z) = algebraMap K F (d z))
    (hc : Constants C d) (s : Finset K) [FiniteDimensional (adjoin C (s : Set K)) K]
    (ms : ∀ x ∈ s, Mode C d x)
    (x : ι → K) (dl : ∀ i, D (l i) = algebraMap K F (d (x i) / x i))
    (a : ι → K) (ha : Rel l a) : ∑ i, a i * (d (x i) / x i) = 0 := by
  refine eliminate d l _ (closed comm dl) ?_ univ a ha (fun i _ => mem_univ i)
  intro b hb db
  obtain ⟨u,hu⟩ := hb
  have eq := differentiate comm dl hu
  simp only [db,map_zero,zero_mul,sum_const_zero] at eq
  have hdu := sub_eq_zero.mp ((map_eq_zero_iff _ (algebraMap K F).injective).mp eq)
  choose c hbc using fun i => hc.2 _ (db i)
  rw [← hdu]
  exact primitive d hc s ms u c x (by simp only [hbc,hdu])

theorem fisher (comm : ∀ z, D (algebraMap K F z) = algebraMap K F (d z))
    (hc : Constants C d) (s : Finset K) [FiniteDimensional (adjoin C (s : Set K)) K]
    (ms : ∀ x ∈ s, Mode C d x)
    (x : ι → K) (dl : ∀ i, D (l i) = algebraMap K F (d (x i) / x i))
    (entropy : Rel l x) : ∑ i, d (x i) ^ 2 / x i = 0 := by
  have e := annihilate comm hc s ms x dl _ (closed comm dl x entropy)
  simpa only [sq, mul_div_assoc] using e

end Unified.LogRows
