import SymmetryOrder.Reaction.Energy

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Reaction.Cell.Family

open Rate

/-!
# From the closed port and a response test to directional energy

The two distributions are arbitrary, including singular measures.
The reference sample may have different apparatus parameters and
different settings from the later sample.
-/

open MeasurableSpace in
theorem separated : CountablySeparated Image := by
  letI : CountablyGenerated Image := instCountablyGeneratedProd (α := Tri) (β := Tri × Tri × Tri)
  letI : SeparatesPoints Image := separatesPointsOfOpensMeasurableSpaceOfT0Space
  exact countablySeparated_of_separatesPoints

attribute [local instance] separated

variable {D : Coupling} {J : Set ℝ} {Ω I : Type*} [MeasurableSpace Ω]
    [StandardBorelSpace Ω] (F : Family D J Ω)
    (clock : I → ℝ) (inJ : ∀ i, clock i ∈ J)
    (q : ∀ i, F.visibility (clock i))
    (p r : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure r]

include inJ q in
theorem full (i : I) :
    ∀ u v : Measure Ω, u.map (fun a => record (metric (F.path a)) (clock i)) =
      v.map (fun a => record (metric (F.path a)) (clock i)) → u = v :=
  (F.view clock inJ q).determines i

theorem law (i j : I) (s t : Sample) (a l b c m d : ℝ) :
    let M := F.view clock inJ q
    total (M.instrument p r i) s a l b = total (M.instrument p r j) t c m d :=
  all_laws (F.view clock inJ q) p r i j s t a l b c m d

theorem chain (neq : p ≠ r) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (i j : I) (a : Ω) (s : Sample) (u l b d : ℝ) :
    let M := F.view clock inJ q
    let P := M.instrument p r i
    let Q := M.instrument p r j
    let x := F.path a (clock j)
    let t := test D x (F.admissible a _ (inJ j))
    let i₀ := total P s u l b
    let w := send Q t k d
    let A := transmit Q t
    i₀ = total Q t k 1 d ∧ 0 < i₀ ∧
    A.trace = density D x.1 x.2.2 ∧
    A.stress = (measured x.2.1 (bending (F.path a) (clock j))).1 ∧
    A.noise = t.arm.dispersion t.r ∧
    (∀ e, w.null i₀ G k e ↔ e = w.read i₀ G k) ∧
    volume x.1 * w.read i₀ G k = energy G k x.1 x.2.1 ∧
    energy G k x.1 x.2.1 = volume x.1 * Intrinsic.charge G k (pair x.2.1) (excess x.2.1) := by
  let M := F.view clock inJ q
  let x := F.path a (clock j)
  have v := F.admissible a _ (inJ j)
  let t := test D x v
  have hp := sensitive M p r neq i
  have hq := sensitive M p r neq j
  have so := F.law clock inJ q p r i j s t u l b k 1 d
  have tr := transport s t u l b k 1 d hp hk hg so
  obtain ⟨m,_,f,_,z⟩ := extract _ hq t
  have y := test_source v
  have e : bending (F.path a) (clock j) = (field D x).2.1 :=
    (fstD (sndD (F.derivative a (inJ j)))).deriv
  refine ⟨so,(sum (M.instrument p r i) s u l b).symm ▸ hp,m.trans y.1,?_,z,tr.2,?_,
    directional _ _ _ _⟩
  · rw [e]
    exact f.trans y.2
  · exact congrArg (fun z => volume x.1 * z) tr.1

end SymmetryOrder.Reaction.Cell.Family
