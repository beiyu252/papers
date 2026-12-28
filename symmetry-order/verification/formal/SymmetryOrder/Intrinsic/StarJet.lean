import SymmetryOrder.Intrinsic.Star

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Star.Body

open Spherical

/-!
# The geometric jets of the interior and exterior

The proper radial derivative is X=q d/dr. For a static lapse N
and areal coordinate r the two nontrivial connection data are
a=q N'/N and b=q/r. The angular variable c is a free frame value.
-/

variable (B : Body)

def insideJet (r c : ℝ) : Jet :=
  ⟨⟨B.accel r,0,0,B.inner r/r,c⟩,1/r^2,0,0,0,0,
    B.c*B.inner r/(3*B.s-B.inner r)-B.accel r^2,0,0,-1/r^2⟩

def outsideJet (r c : ℝ) : Jet :=
  ⟨⟨B.pull r,0,0,B.outer r/r,c⟩,1/r^2,0,0,0,0,
    -2*B.m/r^3-B.pull r^2,0,0,B.m/r^3-(B.outer r/r)^2⟩

def valid (p : Jet) (N q : ℝ → ℝ) (a : ℝ → ℝ) (r : ℝ) :=
  0 < N r ∧ 0 < q r ∧ p.a = q r*deriv N r/N r ∧ p.b = q r/r ∧
    p.Xa = q r*deriv a r ∧ p.Xb = q r*deriv (fun x => q x/x) r

theorem inside_valid {r : ℝ} (h : r ∈ Ioc 0 B.R) (c : ℝ) :
    valid (B.insideJet r c) B.lapse B.inner B.accel r := by
  obtain ⟨p,d,_,e,w⟩ := B.inside ⟨h.1.le,h.2⟩
  have hr := h.1
  have q : 0 < B.inner r := by linarith
  have u : 0 < 1-B.c*r^2 := e ▸ sq_pos_of_pos q
  have x := hasDerivAt_id' r
  have y : HasDerivAt B.inner (-B.c*r/B.inner r) r := by
    convert ((((x.pow 2).const_mul B.c).const_sub 1).sqrt u.ne') using 1
    simp only [Pi.pow_apply,Nat.cast_ofNat]
    rw [← inner]
    field_simp
    ring
  have n := ((y.const_sub (3*B.s)).div_const 2).deriv
  have a := ((x.const_mul B.c).div (y.const_sub (3*B.s)) w.ne').deriv
  have b := (y.div x hr.ne').deriv
  refine ⟨half_pos w,q,?_,rfl,?_,?_⟩
  · change B.accel r = _
    unfold lapse
    rw [n,accel]
    field_simp
  · change B.c*B.inner r/(3*B.s-B.inner r)-B.accel r^2 = _
    unfold accel
    erw [a]
    field_simp
  · change -1/r^2 = _
    erw [b]
    field_simp
    linarith only [e]

theorem outside_valid {r : ℝ} (h : B.R ≤ r) (c : ℝ) :
    valid (B.outsideJet r c) B.outer B.outer B.pull r := by
  obtain ⟨hr,d,_,e⟩ := B.outside h
  have q : 0 < B.outer r := by linarith
  have u : 0 < 1-2*B.m/r := e ▸ sq_pos_of_pos q
  have x := hasDerivAt_id' r
  have y : HasDerivAt B.outer (B.m/(r^2*B.outer r)) r := by
    convert ((((hasDerivAt_const r (2*B.m)).div x hr.ne').const_sub 1).sqrt u.ne') using 1
    simp only [Pi.div_apply]
    rw [← outer]
    field_simp
    ring
  have a := ((hasDerivAt_const r B.m).div ((x.pow 2).mul y)
    (show r^2 * B.outer r ≠ 0 by positivity)).deriv
  have b := (y.div x hr.ne').deriv
  refine ⟨q,q,?_,rfl,?_,?_⟩
  · change B.pull r = _
    rw [y.deriv,pull]
    field_simp
  · change -2*B.m/r^3-B.pull r^2 = _
    have e' : B.pull = (fun _ => B.m) / ((fun x : ℝ => x)^2 * B.outer) := rfl
    rw [e',a]
    simp only [Pi.mul_apply,Pi.pow_apply,Pi.div_apply,Nat.cast_ofNat]
    field_simp
    ring
  · change B.m/r^3-(B.outer r/r)^2 = _
    erw [b]
    field_simp

end SymmetryOrder.Intrinsic.Star.Body
