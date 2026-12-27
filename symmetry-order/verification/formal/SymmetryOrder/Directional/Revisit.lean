import SymmetryOrder.Directional.Screen
import SymmetryOrder.Rate.VisitTable
import SymmetryOrder.Rate.PairDecoder

noncomputable section

open Real

namespace SymmetryOrder.Directional.Revisit

open Rate Rate.Shape Rate.Shape.Sharp

/-!
# Replaying the four-visit obstruction with all directional rates

The first two axes are tangential. The third is radial. The sign of
the directional input is recovered; we do not assume a minimizing axis.
-/

def field (v s : ℝ) := Axes.pack (v+s) (v+s) (v-2*s) 0 0 0
def mark (w : Rod) (t x : ℝ) := field (speed w t) (anisotropy w t * sin x ^ 2)
def atVisit (w : Rod) (t : ℝ) := mark w t (π/2)

theorem true_rod (w : Rod) {t : ℝ} (ha : 0 < scale w t) (hf : f w t = 0)
    (x a b c : ℝ) (hu : a^2+b^2+c^2=1) :
    Axes.ray (mark w t x) a b c = probe w t x (c^2) := by
  rw [rod_read w ha hf]
  simp only [Axes.ray,mark,field,Axes.p0,Axes.p1,Axes.p2,Axes.p3,Axes.p4,Axes.p5,
    coefficient,smul_eq_mul]
  linear_combination (speed w t+anisotropy w t * sin x^2)*hu

theorem codes (v s : ℝ) : Axes.theta (field v s) = v ∧
    Axes.square (Axes.read (field v s)) = v^2 + 4/5*s^2 := by
  rw [Axes.split]
  simp only [Axes.shear,Axes.frobenius,Axes.theta,field,Axes.p0,Axes.p1,
    Axes.p2,Axes.p3,Axes.p4,Axes.p5]
  constructor <;> ring

theorem event (w : Rod) {t v s : ℝ} (h : w.visit t v s) :
    atVisit w t = field v s := by
  rw [atVisit,mark,anisotropy,h.1,h.2.2.1,h.2.2.2,sin_pi_div_two,one_mul,one_pow,mul_one]

variable {D : Type*} [AddCommGroup D] [Module ℝ D] (P : ℝ → Experiment D)
    {i : ℝ} (hi : 0 < i) (same : ∀ t K c, Axes.S (P t) K c + Axes.O (P t) K c = i)
    (w : Rod)

def estimate (i G t : ℝ) :=
  let K := Axes.reconstruct i (Axes.S (P t) (atVisit w t))
  inferred (Axes.theta K) (K 0)/G

include hi same

omit hi in
theorem blind (c : ℝ) :
    let A := mark w 0 c
    let B := mark w π c
    Axes.S (P 0) A 0 = Axes.S (P π) B 0 ∧ Axes.O (P 0) A 0 = Axes.O (P π) B 0 := by
  obtain ⟨h,k,_,_⟩ := w.visits
  have e (t : ℝ) : (P t).I = i := (Axes.formula _ _ _).2.2.symm.trans (same t 0 0)
  have h₁ : Axes.square (Axes.read (mark w 0 c)) = Axes.square (Axes.read (mark w π c)) := by
    rw [mark,mark,(codes _ _).2,(codes _ _).2,anisotropy,anisotropy,h.1,k.1,h.2.2.1,
      h.2.2.2,k.2.2.1,k.2.2.2]
    ring
  dsimp only
  simp [Axes.formula,Axes.signal,Axes.dist,e,h₁]

theorem arrives {t v s : ℝ} (h : w.visit t v s) (G : ℝ) :
    estimate P w i G t = inferred v (v+s)/G := by
  rw [estimate,SymmetryOrder.Directional.Survey.earlier hi (same t),event w h,(codes _ _).1]
  rfl

theorem resolves {Y L : Type*} [MeasurableSpace L] (S : Family Y L)
    (d : S.Axes) (c : ∀ u, S.smooth u) {G : ℝ} (hg : 0 < G) :
    (∀ t ∈ ({0,π,2*π,3*π} : Set ℝ), estimate P w i G t = value S w G t) ∧
    value S w G π < value S w G 0 := by
  obtain ⟨a,b,p,q⟩ := w.visits
  obtain ⟨h₀,h₁,h₂,h₃⟩ := w.table S d c hg
  obtain ⟨u,v,r,l⟩ := w.thresholds
  constructor
  · intro t ht
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at ht
    rcases ht with rfl|rfl|rfl|rfl
    · rw [arrives P hi same w a,h₀,← u]
      exact congrArg (· / G) (branches w.shear).1
    · rw [arrives P hi same w b,h₁,← v,← sub_eq_add_neg]
      exact congrArg (· / G) (branches w.shear).2
    · rw [arrives P hi same w p,h₂,← r]
      exact congrArg (· / G) (branches w.upper).1
    · rw [arrives P hi same w q,h₃,← l]
      exact congrArg (· / G) (branches w.lower).1
  rw [h₁,h₀]
  exact div_lt_div_of_pos_right (by unfold Rod.low Rod.high; nlinarith [sq_pos_of_pos w.positive]) hg

end SymmetryOrder.Directional.Revisit
