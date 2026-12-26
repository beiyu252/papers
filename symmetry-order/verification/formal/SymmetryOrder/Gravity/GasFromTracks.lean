import SymmetryOrder.Gravity.KineticGas

noncomputable section

open Real Set

namespace SymmetryOrder.Radial.Kinetic.Gas

open ProperRound Frame Frame.Axis

/-!
# Combine particle trajectories, two readouts and geometry

The normal component uses the instantaneous local particle energies.
Only the momentum labels at the reference epoch enter k. Neither
redshift, conservation of occupation numbers nor the later mass is an
input to the main theorem. Bijections of particle labels and constancy
of statistical weights within each sector are substantive assumptions.
-/

variable {ι : Type*} [Fintype ι] (b : Gas ι)

def normal (a : ℝ → ℝ) (E : ι → ℝ → ℝ) (G t : ℝ) :=
  0 < a t ∧ DifferentiableAt ℝ a t ∧ DifferentiableAt ℝ (deriv a) t ∧
  (metric a).einstein t (π/2) (π/2) time time =
    8*π*G * ((∑ i, b.count t i * E i t) / Friedmann.vol (a t))

variable {a : ℝ → ℝ} {E : ι → ℝ → ℝ} {r t G : ℝ} {J : Set ℝ}

theorem source_from_tracks (ho : IsOpen J) (hc : IsPreconnected J)
    (hf : ∀ i z, z ∈ J → FreeAt a (E i) (b.m i) z) (hr : r ∈ J) (ht : t ∈ J)
    (hk : ∀ i, b.k i = a r * √(momentumSq (hf i r hr).p))
    (h : b.normal a E G t) : b.source a G t := by
  have he : ∀ i, E i t = energy (b.m i) (b.k i) (a t) := by
    intro i
    rw [hk]
    exact redshift ho hc (hf i) ht hr
  obtain ⟨ha,hd,h₂,hn⟩ := h
  refine ⟨ha,hd,h₂,?_⟩
  simp only [he] at hn
  exact hn

theorem particles_to_gravity (hg : 0 < G)
    (ho : IsOpen J) (hc : IsPreconnected J)
    (hf : ∀ i z, z ∈ J → FreeAt a (E i) (b.m i) z) (hr : r ∈ J) (ht : t ∈ J)
    (hk : ∀ i, b.k i = a r * √(momentumSq (hf i r hr).p))
    (h₀ : b.normal a E G r) (h₁ : b.normal a E G t)
    {α β : ι → Type*} [∀ i, Fintype (α i)] [∀ i, Fintype (β i)]
    (e : ∀ i, α i ≃ β i) (u : ∀ i, α i → ℝ) (v : ∀ i, β i → ℝ)
    (h : ∀ i x, u i x = v i (e i x)) (hu : ∀ i, b.count r i = ∑ x, u i x)
    (hv : ∀ i, b.count t i = ∑ x, v i x)
    (ha : a r ≤ a t) :
    let M := fun z => (metric a).mass G z (π/2)
    b.invariant r t ∧ M t = b.forecast r (a t) ∧
    a r/a t * M r ≤ M t ∧ M t ≤ M r ∧ (a r = a t → M r = M t) :=
  b.scale_law hg
    (b.source_from_tracks ho hc hf hr hr hk h₀)
    (b.source_from_tracks ho hc hf hr ht hk h₁)
    (b.tracking e u v h hu hv) ha

/-- For m>0, k=0 the upper endpoint is exact. For m=0, k>0 it is
the lower endpoint. No common exponent can describe both cases. -/
theorem sharp {c x y : ℝ} (hc : 0 < c) (hx : 0 < x) (hy : x < y) :
    energy c 0 y = energy c 0 x ∧
    energy 0 c y = x/y * energy 0 c x ∧
    energy 0 c y < energy 0 c x ∧
    ¬ ∃ k : ℝ, energy c 0 y = k * energy c 0 x ∧ energy 0 c y = k * energy 0 c x := by
  have he := hx.trans hy
  rw [(endpoints hc.le hc.le hx).1,(endpoints hc.le hc.le hx).2,
    (endpoints hc.le hc.le he).1,(endpoints hc.le hc.le he).2]
  have h := div_lt_div_of_pos_left hc hx hy
  refine ⟨rfl,by field_simp,h,?_⟩
  rintro ⟨k,hk,h'⟩
  have e : k = 1 := mul_right_cancel₀ hc.ne' (hk.symm.trans (one_mul c).symm)
  rw [e,one_mul] at h'
  exact h.ne h'

end SymmetryOrder.Radial.Kinetic.Gas
