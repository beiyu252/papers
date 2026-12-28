import SymmetryOrder.Reaction.RigidMass

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Pulse

open Material

/-!
# The two gains can exchange information without spatial strain
-/

def sample : Medium := ⟨3/2,1,1,0,by norm_num,by norm_num,by norm_num⟩

theorem filled : sample.density = 3/(1:ℝ)^2 := by
  norm_num [sample,Medium.density]

theorem point : π/3 ∈ Ioo (0:ℝ) π := by
  constructor <;> linarith [pi_pos]

def panel (t : ℝ) := assay sample 1 t (π/3) 0
def contrastAt (t : ℝ) := sample.test (clock t (π/3))
def reading (t : ℝ) := symmetry (contrastAt t) (panel t) 0 1 0
def other (t : ℝ) := order (contrastAt t) (panel t) 0 1 0

theorem reference (t : ℝ) :
    reading t + other t = 1/2 ∧
    reading t = (1/2)/(1 + (9+(2/(lapse t (π/3)))^2+9/4)) := by
  have w := response sample (by norm_num) point filled t 0
  have u : (contrastAt t).I = 1/2 := by
    rw [contrastAt,Medium.index]; norm_num [sample]
  have m : (panel t).price 0 1 0 = 9+(2/lapse t (π/3))^2+9/4 := by
    rw [Sample.price,Meter.split]
    change ((panel t).trace+_)^2+_+_*
      (((panel t).stress-_)^2+(panel t).arm.dispersion (panel t).r) = _
    rw [panel,w.1,w.2.1,w.2.2.1,w.2.2.2,filled]
    norm_num [sample]
    ring
  exact ⟨(sum _ _ _ _ _).trans u,by rw [reading,(partition _ _ _ _ _).1,u,m]⟩

theorem different :
    reading 0 = 2/65 ∧ reading (π/2) = 50/1481 ∧
    reading 0 < reading (π/2) ∧ other (π/2) < other 0 := by
  have h : reading 0 = 2/65 := by rw [(reference 0).2]; norm_num [lapse,amp]
  have r : reading (π/2) = 50/1481 := by
    rw [(reference _).2]; norm_num [lapse,amp,sin_pi_div_two,cos_pi_div_three]
  exact ⟨h,r,by rw [h,r]; norm_num,by linarith [(reference 0).1,(reference (π/2)).1]⟩

theorem constant {k : ℝ} (p : 0 ≤ k) (s t b : ℝ) :
    measure sample 1 t (π/3) 0 k b (reading s+other s) = 6*π^2 := by
  have w := (prediction sample (by norm_num) point p filled (by norm_num [sample])
    t 0 b (clock s (π/3)) 0 1 0 (panel s)).2.1
  exact w.trans (by rw [Closed.V]; ring)

end SymmetryOrder.Reaction.Pulse
