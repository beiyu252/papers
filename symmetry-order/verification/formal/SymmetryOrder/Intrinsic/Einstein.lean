import SymmetryOrder.Intrinsic.Spherical

noncomputable section

namespace SymmetryOrder.Intrinsic.Spherical.Jet

open Directional.Berger Index

/-!
# Einstein tensor and the intrinsic signals on a spherical patch

The mixed entries are kept separate until the compatibility
condition from differentiating the radius is imposed.
-/

variable (p : Jet)

theorem scalar_eq : p.scalar = 2*p.radial + 4*p.timeSphere + 4*p.cross + 2*p.round := by
  rw [scalar,p.contraction]
  simp [Directional.Berger.sum,signature,block]
  ring

theorem tensor :
    p.einstein = block (p.round+2*p.cross) (-2*p.transport) (-2*p.momentum)
      (-2*p.timeSphere-p.round) (-p.radial-p.timeSphere-p.cross) := by
  funext i j
  rw [einstein,p.scalar_eq,p.contraction]
  cases i <;> cases j <;> simp [signature,block] <;> ring

def spatial := diagonal (p.l-p.b^2) (-p.Xb-p.b^2) (-p.Xb-p.b^2)
def speeds := diagonal p.h p.u p.u

theorem sectional :
    p.curvature Y Z Z Y = p.round ∧ p.curvature Z X X Z = p.cross ∧
    p.curvature X Y Y X = p.cross ∧ p.curvature Y Z X Z = 0 ∧
    p.curvature Y Z Y X = 0 ∧ p.curvature Z X Y X = 0 := by
  simp [curvature,diff,Directional.Berger.sum,Coeff.gamma,Coeff.bracket,round,cross]
  all_goals repeat' first | constructor | ring1

theorem gauss_eq : gauss p.spatial p.speeds = diagonal p.round p.cross p.cross := by
  rw [spatial,speeds,principal]
  funext i
  fin_cases i <;> simp [diagonal,round,cross] <;> ring

theorem signals :
    trace3 (gauss p.spatial p.speeds) = p.einstein T T ∧
    spread (gauss p.spatial p.speeds) = (4/5)*(p.round-p.cross)^2 := by
  rw [p.gauss_eq,p.tensor,diagonal,pairwise]
  simp [trace3,block]
  constructor <;> ring

theorem actual_values :
    p.einstein T T = p.round + 2*p.cross ∧ p.einstein T X = -2*p.transport ∧
    p.einstein X T = -2*p.momentum ∧ p.einstein X X = -2*p.timeSphere-p.round ∧
    p.einstein Y Y = -p.radial-p.timeSphere-p.cross := by
  rw [p.tensor]
  exact ⟨rfl,rfl,rfl,rfl,rfl⟩

end SymmetryOrder.Intrinsic.Spherical.Jet
