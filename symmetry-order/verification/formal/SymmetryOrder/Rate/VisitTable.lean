import SymmetryOrder.Rate.RoundEvent
import SymmetryOrder.Rate.OneRod

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Four visits, each evaluated by the same rule on the whole scan class
-/

namespace Rod

variable (w : Rod) {Y L : Type*} [MeasurableSpace L] (S : Family Y L)

def shear : Rates := ⟨2*w.ε,w.ε,w.positive.le,le_rfl,by linarith [w.small]⟩
def upper : Rates := ⟨w.plus,0,le_rfl,by linarith [w.range_plus.1],w.range_plus.2⟩
def lower : Rates := ⟨w.minus,0,le_rfl,by linarith [w.range_minus.1],w.range_minus.2⟩

theorem thresholds :
    w.shear.target = w.high ∧ w.shear.reverse = w.low ∧
    w.upper.target = w.right ∧ w.lower.target = w.left := by
  rw [w.shear.exact_form.1,w.upper.exact_form.1,w.lower.exact_form.1]
  simp only [shear,Rates.reverse,high,low,upper,lower,right,left]
  refine ⟨?_,?_,?_,?_⟩
  all_goals ring

theorem rounded {G t k : ℝ} (d : S.Axes) (c : ∀ u, S.smooth u)
    (hg : 0 < G) (u : Rates) (hk : k = 1 ∨ k = -1) (h : w.visit t u.v (k*u.s)) :
    value S w G t = (if k = 1 then u.target else u.reverse)/G := by
  have a : anisotropy w t = k*u.s := by rw [anisotropy,h.1,one_mul,h.2.2.2]
  have e := (exact_event S w d u (c u) hg (by linarith [h.1])
    h.2.1 h.2.2.1 hk a).2.2.2
  rw [e,h.1]
  ring

theorem table {G : ℝ} (d : S.Axes) (c : ∀ u, S.smooth u) (hg : 0 < G) :
    value S w G 0 = w.high/G ∧ value S w G π = w.low/G ∧
    value S w G (2*π) = w.right/G ∧ value S w G (3*π) = w.left/G := by
  obtain ⟨a,b,p,q⟩ := w.visits
  have a' := w.rounded S d c hg w.shear (t := 0) (k := 1) (Or.inl rfl)
    (by rw [one_mul]; exact a)
  have b' := w.rounded S d c hg w.shear (t := π) (k := -1) (Or.inr rfl)
    (by rw [neg_one_mul]; exact b)
  have p' := w.rounded S d c hg w.upper (t := 2*π) (k := 1) (Or.inl rfl)
    (by rw [one_mul]; exact p)
  have q' := w.rounded S d c hg w.lower (t := 3*π) (k := 1) (Or.inl rfl)
    (by rw [one_mul]; exact q)
  obtain ⟨v,r,s,t⟩ := w.thresholds
  simpa only [if_true,if_neg (by norm_num : (-1:ℝ) ≠ 1),v,r,s,t] using
    And.intro a' (And.intro b' (And.intro p' q'))

theorem signal {x r : ℝ} (hl : coefficient x r = w.L) {t v s : ℝ} (h : w.visit t v s) :
    probe w t x r = v+w.L*s := by
  rw [rod_read w (by linarith [h.1]) h.2.1,hl,anisotropy,h.1,one_mul,h.2.2.1,h.2.2.2]

theorem repeats {x r : ℝ} (hl : coefficient x r = w.L) :
    probe w 0 x r = w.plus ∧ probe w π x r = w.minus ∧
    probe w (2*π) x r = w.plus ∧ probe w (3*π) x r = w.minus := by
  obtain ⟨a,b,p,q⟩ := w.visits
  rw [w.signal hl a,w.signal hl b,w.signal hl p,w.signal hl q,plus,minus]
  refine ⟨?_,?_,?_,?_⟩
  all_goals ring

end Rod

end SymmetryOrder.Rate.Shape.Sharp
