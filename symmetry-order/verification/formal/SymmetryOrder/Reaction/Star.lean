import SymmetryOrder.Reaction.Matter
import SymmetryOrder.Reaction.NoEdge
import SymmetryOrder.Intrinsic.Binding
import SymmetryOrder.Intrinsic.Twins

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Material

open Intrinsic Intrinsic.Spherical

/-!
# A static bound body with a coherent source

The stress multiplier enforces incompressibility. On the constraint
surface only the proper particle count contributes to the material
energy. The calibrated exterior measurement includes binding.
-/

def joint (D : Medium) (G R : ℝ) := (8*π*G*D.density/3)*R^2 ≤ 3/4

def star (D : Medium) {G R : ℝ} (g : 0 < G) (p : 0 < R)
    (ok : joint D G R) : Star.Body :=
  ⟨8*π*G*D.density/3,R,div_pos (mul_pos (by positivity) D.positive) (by norm_num),p,ok⟩

variable (D : Medium) {G R : ℝ} (g : 0 < G) (p : 0 < R) (ok : joint D G R)

theorem interior {r : ℝ} (h : r ∈ Ioc 0 R) (j t : ℝ) :
    let B := star D g p ok
    let N := B.lapse r
    let m := D.device.mean (D.live (N*t))
    let P := B.pressure r
    0 < N ∧ (B.insideJet r j).einstein = Jet.block (8*π*G*m) 0 0 P P ∧
    0 ≤ P ∧ P ≤ 8*π*G*m ∧
    (8*π*G*m + P)*N = 8*π*G*m*B.s ∧
    HasDerivAt (fun s => D.live (N*s)) (turn (0,0,D.μ*N) (D.live (N*t))) t := by
  let B := star D g p ok
  have n := (B.inside_valid h j).1
  have a : 3*B.c = 8*π*G*D.density := by change 3*(_/3) = _; ring
  have h' : r ∈ Icc 0 B.R := ⟨h.1.le,h.2⟩
  have w := (B.inside h').2.2.2.2
  dsimp only
  rw [(D.work _ 0).2.1,← a]
  refine ⟨n,(B.interior h j).1,(B.dominant h').1,(B.dominant h').2,?_,?_⟩
  · change (3*B.c+B.pressure r)*B.lapse r = _
    rw [Star.Body.pressure,Star.Body.lapse]
    field_simp
    ring
  exact D.evolution (by simpa only [mul_one] using (hasDerivAt_id' t).const_mul (B.lapse r))

theorem mass :
    (star D g p ok).mass G = (4*π/3)*R^3*D.density := by
  unfold Star.Body.mass Star.Body.m star
  dsimp only
  field_simp
  ring

theorem material {r : ℝ} (h : r ∈ Ioc 0 R) (t : ℝ) :
    let B := star D g p ok
    B.radial G r = 4*π*r^2/B.inner r * D.device.mean (D.live (B.lapse r*t)) := by
  let B := star D g p ok
  have d := (B.inside_valid h 0).2.1
  dsimp only
  rw [(D.work _ 0).2.1,Star.Body.radial]
  change 3*(8*π*G*D.density/3)*r^2/(2*G*B.inner r) = 4*π*r^2/B.inner r*D.density
  field_simp
  ring

theorem binding :
    let B := star D g p ok
    0 < B.mass G ∧ B.mass G < B.core G ∧
    3*B.c^2*R^5/(20*G) ≤ B.core G-B.mass G := by
  let B := star D g p ok
  refine ⟨div_pos B.mpos g,B.overcounts g le_rfl,?_⟩
  rw [le_sub_iff_add_le]
  apply le_trans _ (B.bound g)
  change _ + B.c*R^3/2/G ≤ (1+3*(B.c*R^2)/10)*(B.c*R^3/2/G)
  apply le_of_eq
  ring

theorem measured {r : ℝ} (h : R ≤ r) (j : ℝ) (a : D.u ≠ 0) (s t : ℝ)
    (S : Sample) (b l d : ℝ) :
    let B := star D g p ok
    let y := B.outsideJet r j
    let x := Tail.site y D.device (D.live t) (D.allowed _)
    let M := Tail.weigh G r (transmit (D.test t) x)
    let i := D.info s S b l d
    M = B.mass G ∧ M < B.core G ∧
    M = (4*π/3)*R^3*Medium.predict D.n D.μ D.z (norm2 (D.live t)) i := by
  let B := star D g p ok
  let y := B.outsideJet r j
  have pos := p.trans_le h
  have m := B.mpos
  have b' : 0 < B.tide r := div_pos m (pow_pos pos _)
  have k : y.cross ≤ y.round := by
    obtain ⟨u,v,_⟩ := B.outside_curvature h j
    exact v.trans_le (by rw [show y.round = _ from u]; linarith)
  have c : 0 < (D.test t).I := by rw [D.index]; positivity
  dsimp only
  rw [Tail.shell _ c _ k pos rfl]
  have e : Jet.mass G r (r*y.u) (r*y.b) = B.mass G := by
    change Jet.mass G r (r*0) (r*(B.outer r/r)) = _
    rw [mul_zero,mul_div_cancel₀ _ pos.ne',B.sphere_mass h]
  rw [e,D.recovered]
  exact ⟨rfl,B.overcounts g le_rfl,mass D g p ok⟩

end SymmetryOrder.Reaction.Material
