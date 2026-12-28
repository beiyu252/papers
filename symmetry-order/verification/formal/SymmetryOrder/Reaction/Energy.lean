import SymmetryOrder.Reaction.Bridge
import SymmetryOrder.Reaction.Family

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Reaction.Cell

open Rate Intrinsic

/-!
# A complete signal path for a self-consistent quantum source

Proper periods have product 1/n. The geometric output uses the
volume calibration. It does not assign a global charge to the
Hamiltonian constraint.
-/

def hdiag (h : Tri) := diagonal h.1 h.2.1 h.2.2

def test (D : Coupling) (x : Phase) (v : valid D x) : Sample :=
  ⟨0,hdiag x.2.1,force x.1 x.1.1 D.first,x.2.2,v.2.1⟩

def volume (y : Tri) := (invVol y)⁻¹
def energy (G k : ℝ) (y h : Tri) := amount G k (volume y) 0 (hdiag h)
def excess (h : Tri) := spread (gauss 0 (hdiag h))

theorem trace_read (h : Tri) : trace3 (gauss 0 (hdiag h)) = pair h := by
  rw [hdiag,principal]
  simp [trace3,pair]
  ring

theorem unequal (h : Tri) :
    excess h = (2/5)*((h.2.1*h.2.2-h.2.2*h.1)^2+
      (h.2.2*h.1-h.1*h.2.1)^2+(h.1*h.2.1-h.2.1*h.2.2)^2) := by
  simp [excess,hdiag,principal,pairwise]

theorem test_source {D : Coupling} {x : Phase} (v : valid D x) :
    (test D x v).trace = density D x.1 x.2.2 ∧
    (test D x v).stress = (measured x.2.1 (field D x).2.1).1 := by
  rw [observed D x v]
  exact ⟨(trace_read _).trans v.2.2,force_mean _ _ _ _⟩

theorem directional (G k : ℝ) (y h : Tri) :
    energy G k y h = volume y * charge G k (pair h) (excess h) := by
  rw [energy,amount,Intrinsic.density,trace_read]
  rfl

theorem proper (G k : ℝ) {y : Tri} (v : positive y) (h : Tri) :
    energy G k y h =
      spatialLaw G k 1 1 (1/y.1) (1/y.2.1) (1/y.2.2)
        (h.1/y.1) (h.2.1/y.2.1) (h.2.2/y.2.2) 0 := by
  have a (x z : ℝ) (p : 0 < z) : x/z / (1*(1/z)) = x := by field_simp
  rw [spatialLaw,a _ _ v.1,a _ _ v.2.1,a _ _ v.2.2,
    show 1*(1/y.1)*(1/y.2.1)*(1/y.2.2) = volume y by
      unfold volume invVol
      simp only [one_mul,one_div,mul_inv]]
  rfl

theorem split_energy {D : Coupling} {x : Phase} (v : valid D x)
    {G : ℝ} (g : 8*π*G = 1) (k : ℝ) :
    let U := cell D x.1 x.2.2
    let V := volume x.1
    let E := energy G k x.1 x.2.1
    |U| ≤ E ∧
      (E-|U|)*(E+|U|+2*k*V) = V^2*excess x.2.1 := by
  have n := npos v.1
  have h : 0 < volume x.1 := inv_pos.mpr n
  have w : |cell D x.1 x.2.2| = volume x.1 * |pair x.2.1| := by
    rw [v.2.2,density,abs_mul,abs_of_pos n,volume,inv_mul_cancel_left₀ n.ne']
  have z : 0 ≤ excess x.2.1 := spread_nn _
  dsimp only
  rw [w,directional,charge,g,div_one]
  refine ⟨mul_le_mul_of_nonneg_left (Intrinsic.lower _ _ z) h.le,?_⟩
  exact (show _ = _ from calc
    _ = volume x.1^2 * ((response k (pair x.2.1) (excess x.2.1) - |pair x.2.1|) *
      (response k (pair x.2.1) (excess x.2.1) + |pair x.2.1| + 2*k)) := by ring
    _ = _ := by rw [invariant k _ z])

theorem periods {x : ℝ → Phase} {D : Coupling} {t : ℝ}
    (d : HasDerivAt x (field D (x t)) t) (v : valid D (x t)) :
    HasDerivAt (fun s => ((x s).1.1)⁻¹) ((x t).2.1.1/(x t).1.1) t ∧
    HasDerivAt (fun s => ((x s).1.2.1)⁻¹) ((x t).2.1.2.1/(x t).1.2.1) t ∧
    HasDerivAt (fun s => ((x s).1.2.2)⁻¹) ((x t).2.1.2.2/(x t).1.2.2) t := by
  have a {f : ℝ → ℝ} {b : ℝ} (e : HasDerivAt f (-b*f t) t) (p : 0 < f t) :
      HasDerivAt (fun s => (f s)⁻¹) (b/f t) t := by
    convert e.inv p.ne' using 1
    field_simp
  exact ⟨a (fstD (fstD d)) v.1.1,a (fstD (sndD (fstD d))) v.1.2.1,
    a (sndD (sndD (fstD d))) v.1.2.2⟩

end SymmetryOrder.Reaction.Cell
