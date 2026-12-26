import SymmetryOrder.Rate.FourVisits

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Uniform bounds throughout the four-visit history
-/

namespace Rod

variable (w : Rod)

theorem limits (t : ℝ) : |J t| ≤ 3/2 ∧ |J₁ t| ≤ 1 ∧ |J₂ t| ≤ 3/4 ∧
    |M t| ≤ 3/2 ∧ |M₁ t| ≤ 1/2 ∧ |M₂ t| ≤ 1/4 := by
  have a := abs_le.mp (abs_sin_le_one t)
  have b := abs_le.mp (abs_cos_le_one t)
  have c := abs_le.mp (abs_sin_le_one (t/2))
  have d := abs_le.mp (abs_cos_le_one (t/2))
  simp only [J,J₁,J₂,M,M₁,M₂,abs_le]
  repeat' constructor
  all_goals linarith

theorem amplitudes (t : ℝ) :
    |w.envelope t| ≤ 5/2 ∧ |w.env₁ t| ≤ 1 ∧ |w.env₂ t| ≤ 3/4 := by
  have hl : |w.L/2| ≤ 1 := abs_le.mpr ⟨by linarith [w.orientation.1],by linarith [w.orientation.2]⟩
  obtain ⟨a,b,c,_⟩ := limits t
  have l := abs_le.mp (Original.prod hl a)
  refine ⟨?_,by simpa [env₁] using Original.prod hl b,by simpa [env₂] using Original.prod hl c⟩
  unfold envelope
  rw [abs_le]
  constructor <;> linarith

theorem bands (t : ℝ) :
    (199/200 ≤ w.a t ∧ w.a t ≤ 201/200) ∧ |w.a₁ t| ≤ 1/100 ∧ |w.a₂ t| ≤ 1/50 ∧
    |w.b t| ≤ 1/200 ∧ |w.b₁ t| ≤ 1/200 ∧ |w.b₂ t| ≤ 1/200 := by
  have e : |w.ε| ≤ 1/1000 := (abs_of_pos w.positive).trans_le w.small
  obtain ⟨l,p,q⟩ := w.amplitudes t
  obtain ⟨_,_,_,r,s,u⟩ := limits t
  have A := abs_le.mp (Original.prod (abs_sin_le_one (2*t)) l)
  have B := abs_le.mp (Original.prod (abs_cos_le_one (2*t)) l)
  have C := abs_le.mp (Original.prod (abs_sin_le_one (2*t)) p)
  have D := abs_le.mp (Original.prod (abs_cos_le_one (2*t)) p)
  have E := abs_le.mp (Original.prod (abs_sin_le_one (2*t)) q)
  have F := abs_le.mp (Original.prod (abs_sin_le_one t) r)
  have H := abs_le.mp (Original.prod (abs_cos_le_one t) r)
  have I := abs_le.mp (Original.prod (abs_sin_le_one t) s)
  have K := abs_le.mp (Original.prod (abs_cos_le_one t) s)
  have L := abs_le.mp (Original.prod (abs_sin_le_one t) u)
  have a' := abs_le.mp (Original.prod e (Original.prod (abs_sin_le_one (2*t)) l))
  have bound (x : ℝ) : |x| ≤ 5 → |w.ε*x| ≤ 1/200 :=
    fun h => (Original.prod e h).trans (by norm_num)
  unfold a a₁ a₂ b b₁ b₂
  refine ⟨⟨by linarith only [a'.1],by linarith only [a'.2]⟩,?_,?_,?_,?_,?_⟩
  · apply le_trans (Original.prod e (s := 10) _) (by norm_num)
    rw [abs_le]
    constructor <;> linarith only [B.1,B.2,C.1,C.2]
  · apply le_trans (Original.prod e (s := 20) _) (by norm_num)
    rw [abs_le]
    constructor <;> linarith only [A.1,A.2,D.1,D.2,E.1,E.2]
  · exact bound _ (by rw [abs_le]; constructor <;> linarith)
  · exact bound _ (by rw [abs_le]; constructor <;> linarith only [H.1,H.2,I.1,I.2])
  · exact bound _ (by rw [abs_le]; constructor <;> linarith only [F.1,F.2,K.1,K.2,L.1,L.2])

end Rod

instance history : Motion Rod where
  a := Rod.a
  a₁ := Rod.a₁
  a₂ := Rod.a₂
  b := Rod.b
  b₁ := Rod.b₁
  b₂ := Rod.b₂
  ok := fun _ => True
  jet := Rod.jet
  band := fun w _ => w.bands

end SymmetryOrder.Rate.Shape.Sharp
