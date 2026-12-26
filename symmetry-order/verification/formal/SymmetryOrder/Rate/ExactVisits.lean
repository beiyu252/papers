import SymmetryOrder.Rate.RoundEvent
import SymmetryOrder.Rate.Separated

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# The optimized gap for the original pair of visits

A second axis and the weighted sampling data strengthen the bounds
proved for a latitude-only family. The estimate for a single fixed
latitude sweep remains a different quantity.
-/

open Lens

variable {ε G : ℝ} (e : small ε)

def visitRates (e : small ε) : Rates :=
  ⟨2*ε,ε,e.1.le,le_rfl,by linarith [e.2]⟩

theorem visit_values :
    (visitRates e).target = 1+8/5*ε^2 ∧
    (visitRates e).reverse = 1+ε^2 := by
  rw [(visitRates e).exact_form.1]
  simp only [visitRates,Rates.reverse]
  constructor <;> ring

variable {Y L : Type*} [MeasurableSpace L] (S : Scans Y L ε)

def marked : Family Y L := ⟨S.leaf,S.left,S.right,S.cont⟩

theorem same_energy (k : ℝ) :
    S.E G k = (marked S).E (visitRates e) (1/(2*G)) k := by
  have eq : (visitRates e).curvature k = K ε k := by
    funext b
    dsimp only [Rates.curvature,Rates.angular,visitRates,K,Lens.D,Lens.principal]
    ring
  have p : S.profile G k = (marked S).profile (visitRates e) (1/(2*G)) k := by
    funext y t
    dsimp only [Scans.profile,Family.profile,Leaf.read,Leaf.moment,marked,mass,weighted]
    rw [eq]
    ring
  rw [Scans.E,Family.E,p]

theorem improved (hg : 0 < G) (c : (marked S).smooth (visitRates e)) :
    ENNReal.ofReal ((1+8/5*ε^2)/G) ≤ S.E G 1 := by
  rw [same_energy e S]
  have a := ((marked S).lower _ (by positivity : 0 < 1/(2*G)) c).1
  rw [(visit_values e).1,show 2*(1/(2*G)*(1+8/5*ε^2)) = (1+8/5*ε^2)/G by ring] at a
  exact a

variable (d : (marked S).Axes) (c : (marked S).smooth (visitRates e)) (hg : 0 < G)

include d c hg

theorem both :
    S.E G 1 = ENNReal.ofReal ((1+8/5*ε^2)/G) ∧
    S.E G (-1) = ENNReal.ofReal ((1+ε^2)/G) := by
  obtain ⟨p,q⟩ := Family.exact_pair d _ (by positivity : 0 < 1/(2*G)) c
  rw [same_energy e S,same_energy e S,p,q,(visit_values e).1,(visit_values e).2]
  constructor <;> congr 1 <;> ring

theorem optimized_gap :
    (S.E G 1).toReal - (S.E G (-1)).toReal = 3*ε^2/(5*G) := by
  obtain ⟨a,b⟩ := both e S d c hg
  rw [a,b,ENNReal.toReal_ofReal (by positivity),ENNReal.toReal_ofReal (by positivity)]
  ring

theorem minimax {Z : Type*} {tag : ℝ → Z} (hc : ∀ t u, tag t = tag u)
    (F : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → (ℝ → ℝ → ℝ) → ℝ) :
    let A := (S.E G 1).toReal
    let B := (S.E G (-1)).toReal
    let error := fun x y => max |A-x| |B-y|
    3*ε^2/(10*G) ≤ error (Scans.forecast tag F ε 0) (Scans.forecast tag F ε π) ∧
    error ((A+B)/2) ((A+B)/2) = 3*ε^2/(10*G) := by
  have v := Scans.equal_inputs e tag F hc
  have k := optimized_gap e S d c hg
  let A := (S.E G 1).toReal
  let B := (S.E G (-1)).toReal
  have eq : 3*ε^2/(10*G) = (A-B)/2 := by unfold A B; rw [k]; ring
  have p : 0 ≤ (A-B)/2 := eq ▸ (by positivity : 0 ≤ 3*ε^2/(10*G))
  dsimp only
  rw [eq,v,max_comm]
  refine ⟨(Radial.ScalarCycle.pair_bound B A _).1,?_⟩
  change max |A-(A+B)/2| |B-(A+B)/2| = _
  rw [show A-(A+B)/2 = (A-B)/2 by ring,show B-(A+B)/2 = -((A-B)/2) by ring,
    abs_neg,abs_of_nonneg p,max_self]

end SymmetryOrder.Rate.Shape.Sharp
