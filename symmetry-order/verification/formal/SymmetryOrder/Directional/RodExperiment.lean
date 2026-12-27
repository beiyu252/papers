import SymmetryOrder.Directional.Screen

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

open Rate Rate.Directions

/-!
# From six actual lengths to the input of the survey

The frame is fixed at the event before differentiation. Its
orthonormality is stated as a single polynomial identity. The
lapse N can vary across the surface and along the history.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    (r : Rods X V) (t : ℝ) (x : X) (n : V)

def axis := vector (r.v (r.space t) x) (r.w (r.space t) x) n

structure Ready : Prop where
  smooth : ∀ y z, DifferentiableAt ℝ (fun s => r.space s 0 x y z) t
  frame : ∀ a b c, let d := axis r t x n a b c
                   r.space t 0 x d d = a^2+b^2+c^2

def actualRate (a b c : ℝ) :=
  let d := axis r t x n a b c
  (r.screen t).R * (deriv (fun s => log (length r x d s)) t / r.room.N t x)

def sixRates : Six ℝ :=
  let g := actualRate r t x n
  pack (g (√p) (√q) 0) (g (√p) (-√q) 0) (g 0 (√p) (√q))
    (g 0 (√p) (-√q)) (g (√q) 0 (√p)) (g (-√q) 0 (√p))

theorem rods (h : Ready r t x n) :
    sixRates r t x n = read (atRod r t x n) := by
  have e (a b c : ℝ) (u : a^2+b^2+c^2 = 1) :
      actualRate r t x n a b c = ray (atRod r t x n) a b c :=
    (all_lengths r t x h.smooth _ _ _ _ _ _ ((h.frame a b c).trans u)).symm
  obtain ⟨a,b,_⟩ := roots
  rw [directions,sixRates]
  congr 1 <;> apply e <;> simp only [neg_sq,a,b] <;> linarith [weights.2.2.1]

theorem observed (h : Ready r t x n) :
    decode (sixRates r t x n) = atRod r t x n := by
  rw [rods r t x n h,inverse]

end SymmetryOrder.Directional.Axes
