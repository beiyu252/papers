import SymmetryOrder.Directional.Complete
import SymmetryOrder.Directional.Forced
import SymmetryOrder.Directional.StaticUniverse

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter.Standing

open Hopf
/-!
# Realization with no adjustable proof premises

The metric is static. One branch has an electric field changing
at the origin. Every other model parameter and the two actual
preparation laws are explicit.
-/

variable {a b G : ℝ} (ha : 0 < a) (hb : 0 < b) (lt : b < a)

def lab : Laboratory Bool univ where
  path := (sample ha hb lt).path
  L _ _ := 2*twist a b^2
  N _ := 1
  Λ := lambda a b
  region := ordConnected_univ
  interior := isOpen_univ
  clock := continuousOn_const
  field x s _ := Path.reduce.mpr
    ⟨solves ha hb lt.le (phase x) s,(density ha hb lt.le (phase x) s).symm⟩
  separate x y h := distinguish ha hb lt x y (fun t ht => (h t ht).1)
  observe _ _ := measurable_of_countable _

include ha hb lt

theorem realized (hg : 0 < G) (s t : (univ : Set ℝ)) :
    let M := lab ha hb lt
    let T := M.sample.totalRead left right s 0 0 G false
    0 < deriv (M.path false).E 0 ∧
    (∀ x u, (M.path x).Physical 1 M.Λ (M.L x u) u) ∧
    (∀ x u, let l := M.L x u
            let r := (M.path x).light u
            0 < l ∧ |r| ≤ l+r ∧ |-r| ≤ l+r) ∧
    M.sample.Outcome left right s t 0 0 G false ∧
    T t = T s ∧ T t = ENNReal.ofReal (fixed G a b) ∧ 0 < T t ∧ T t < ⊤ := by
  let M := lab ha hb lt
  have h := M.full left right s t 0 0 false distinct hg
  have k : ∀ x u, 0 < M.L x u := by
    intro x u
    have hp := (order ha hb lt.le).1
    change 0 < 2*twist a b^2
    positivity
  exact ⟨(moving ha hb lt.le 0 lt).1,fun x u => M.field x u (mem_univ _),
    fun x u => ⟨k x u,(positive_energy _ _ _ (k x u).le).2⟩,h.2.1,
    h.2.2 a b (fun _ _ => ⟨rfl,rfl⟩)⟩

end SymmetryOrder.Directional.Berger.Matter.Standing
