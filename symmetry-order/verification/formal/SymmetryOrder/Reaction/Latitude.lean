import SymmetryOrder.Reaction.Universe

noncomputable section

namespace SymmetryOrder.Reaction

open Pauli Rate

/-!
# A source contrast whose value fixes the absolute longitudinal polarization

The second preparation is a rotation by π about the z axis. It leaves
all longitudinal sources unchanged. Purity is an explicit premise.
-/

def mirror (r : Tri) : Tri := (-r.1,-r.2.1,r.2.2)

theorem same_length (r : Tri) : norm2 (mirror r) = norm2 r := by
  simp [sq_components,mirror]

theorem same_source (r : Tri) (a b : ℝ) :
    (axis a b).mean (mirror r) = (axis a b).mean r ∧
    (axis a b).dispersion (mirror r) = (axis a b).dispersion r := by
  simp [Meter.mean,Meter.dispersion,axis,inner3,mirror]

theorem second_solution {r : ℝ → Tri} {t w : ℝ}
    (h : HasDerivAt r (turn (0,0,w) (r t)) t) :
    HasDerivAt (fun s => mirror (r s)) (turn (0,0,w) (mirror (r t))) t := by
  convert (fstD h).neg.prodMk ((fstD (sndD h)).neg.prodMk (sndD (sndD h))) using 1
  ext <;> simp [mirror,turn,wedge]

theorem valid_mirror {r : Tri} (h : ball r) : ball (mirror r) := by
  rwa [ball,same_length]

def contrast (r : Tri) (h : ball r) :=
  observe (prepare r h) (prepare (mirror r) (valid_mirror h))

theorem transverse (r : Tri) (p : norm2 r = 1) :
    (contrast r p.le).I = (1-r.2.2^2)/2 := by
  have h := Pauli.pure p ((same_length r).trans p)
  have e : inner3 r (mirror r) = 2*r.2.2^2-1 := by
    simp [inner3,mirror]
    rw [sq_components] at p
    linarith
  rw [e] at h
  exact h.trans (by ring)

theorem stress_noise (r : Tri) (p : norm2 r = 1) (a b : ℝ) :
    (axis a b).dispersion r = 2*b^2*(contrast r p.le).I := by
  rw [transverse r p]
  simp [Meter.dispersion,axis,inner3,norm2]
  ring

theorem projection {r : Tri} (p : norm2 r = 1) {i : ℝ} (e : i = (contrast r p.le).I) :
    Real.sqrt (1-2*i) = |r.2.2| := by
  rw [e,transverse r p,show 1-2*((1-r.2.2^2)/2) = r.2.2^2 by ring,Real.sqrt_sq_eq_abs]

theorem mixed (r : Tri) (p : ball r) :
    (contrast r p).I = (r.1^2+r.2.1^2)/2 := by
  have a : inner3 (center r (mirror r)) (gap r (mirror r)) = 0 := by
    rw [(polarized _ _).2.2,same_length,sub_self,zero_div]
  change info _ _ _ _ = _
  rw [Pauli.contrast,quotient,a,zero_pow (by norm_num : 2 ≠ 0),zero_div,add_zero]
  simp [gap,mirror,sq_components]
  ring

theorem ambiguous :
    ∃ r s : Tri, ∃ p : ball r, ∃ q : ball s,
      0 < (contrast r p).I ∧ (contrast r p).I = (contrast s q).I ∧
        0 < r.2.2 ∧ r.2.2 < s.2.2 := by
  refine ⟨(1/2,0,1/4),(1/2,0,1/2),by norm_num [ball,sq_components],
    by norm_num [ball,sq_components],?_⟩
  norm_num [mixed]

end SymmetryOrder.Reaction
