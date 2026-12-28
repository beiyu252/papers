import SymmetryOrder.Reaction.Curved
import SymmetryOrder.Reaction.Rate
import SymmetryOrder.Reaction.Bridge

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Closed

open Intrinsic

/-!
# An internal quantum contrast coupled to its own source

The two preparations have opposite transverse spin. They source
identical geometries and identical pressure at every time.
-/

theorem reflected {u v : ℝ} (h : onShell u v) : onShell (-u) v := by
  unfold onShell at *
  rwa [neg_sq]

variable (A : ℝ) {v u : ℝ} (h : onShell u v)

def trial (t : ℝ) :=
  Rate.observe (Pauli.prepare _ (amplitude A v u t h).le)
    (Pauli.prepare _ (amplitude A v (-u) t (reflected h)).le)

def sample (t : ℝ) : Sample :=
  let a := length A v t
  ⟨diagonal (1/a^2) (1/a^2) (1/a^2),diagonal (v/a) (v/a) (v/a),
    rho a,state A v u t,(amplitude A v u t h).le⟩

theorem info (t : ℝ) : (trial A h t).I = u^2/2 := by
  have b := Pauli.pure (amplitude A v u t h) (amplitude A v (-u) t (reflected h))
  have e : inner3 (state A v u t) (state A v (-u) t) = (3*v^2)^2-u^2 := by
    simp [state,circle,inner3]
    linear_combination -u^2 * sin_sq_add_cos_sq (phase A v t)
  rw [e] at b
  unfold onShell at h
  exact b.trans (by linarith)

theorem invisible (t : ℝ) (p : u ≠ 0) :
    state A v u t ≠ state A v (-u) t ∧
    (∀ a, (rho a).mean (state A v u t) = (rho a).mean (state A v (-u) t) ∧
      (stress a).mean (state A v u t) = (stress a).mean (state A v (-u) t)) ∧
    ∀ a l b, (sample A h t).price a l b = (sample A (reflected h) t).price a l b := by
  refine ⟨?_,?_,?_⟩
  · intro e
    have z := (Pauli.contrast_iff (amplitude A v u t h).le
      (amplitude A v (-u) t (reflected h)).le).2 e
    have f : (trial A h t).I = 0 := z
    rw [info] at f
    exact (by positivity : 0 < u^2/2).ne f.symm
  · intro a
    simp only [rho,stress,state,spin_mean,and_self]
  · intro a l b
    simp only [Sample.price,Meter.split,sample,Sample.trace,Sample.B,
      Sample.shearCost,rho,state,spin_mean,spin_noise]

theorem sum_law (t a l b : ℝ) :
    total (trial A h t) (sample A h t) a l b = u^2/2 := (sum _ _ _ _ _).trans (info A h t)

def ref (s : ℝ) := total (trial A h s) (sample A h s) 0 1 0

def read (G k s t b : ℝ) :=
  V*length A v t^3 * (send (trial A h t) (sample A h t) k b).read (ref A h s) G k

variable {A t G k : ℝ} (p : u ≠ 0) (ha : 0 < length A v t) (hk : 0 ≤ k)
  (g : 8*π*G = 1)

include p hk in
theorem calibrated (A s t b G : ℝ) :
    read A h G k s t b = Homogeneous.total G k V 1 (length A v) (fun _ => v) t := by
  have hi : 0 < (trial A h t).I := by rw [info]; positivity
  rw [read,ref,sum_law,← info A h t,decoder hi _ _ hk,
    Homogeneous.total,spatialLaw,amount]
  simp only [sample,Sample.B,one_mul]
  rw [show V*length A v t^3 = V*length A v t*length A v t*length A v t by ring]

include p ha hk g in
theorem energy (s b : ℝ) :
    read A h G k s t b = (K (length A v t)).mean (state A v u t) ∧
    read A h G k s t b = 3*V*length A v t*(1+v^2) ∧
    0 < read A h G k s t b := by
  rw [calibrated h p hk,Homogeneous.identity hk ha,g,div_one,
    abs_of_pos (show (0:ℝ) < 1+v^2 by positivity),(source _ _ _ _ _).2.2.1]
  have w := vol
  exact ⟨rfl,rfl,by positivity⟩

end SymmetryOrder.Reaction.Closed
