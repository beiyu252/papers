import SymmetryOrder.Gravity.ScalarCycle

noncomputable section

open Real Set

namespace SymmetryOrder.Radial.ScalarCycle

open ProperRound

/-!
# A two-event obstruction on one solution

I may take values in any type. It can be the whole family of conserved
quantities. Scale may be any function of the intrinsic round metric and
of the sign of the expansion. The argument is independent of how I is made.
-/

theorem events :
    a 0 = 1 ∧ a π = 1 ∧ speed 0 = 1/32 ∧ speed π = 3/32 ∧
    0 < deriv a 0 ∧ 0 < deriv a π ∧ 0 < π := by
  have es : sin (3*π) = 0 := by
    rw [show (3:ℝ)*π = 2*π+π by ring,Real.sin_add]
    simp
  have ec : cos (3*π) = -1 := by
    rw [show (3:ℝ)*π = 2*π+π by ring,Real.cos_add]
    simp
  norm_num [a,speed,deriv_a,es,ec,pi_pos]

def top (G t : ℝ) := model.mass G t (π/2)

theorem observed {s : ℝ} (hs : 0 < s) (G t : ℝ) :
    LocalRecovery.measured model G t (π/2) s (π/2) = top G t :=
  LocalRecovery.sphere (regular t (by simp) (by simp)) hs G

variable {G : ℝ}

theorem maximum (hg : 0 < G) (t : ℝ) :
    IsGreatest (model.mass G t '' Icc 0 π) (top G t) := by
  rw [top,model,equator (pos t)]
  exact max_sphere hg (pos t)

theorem gap (hg : 0 < G) :
    top G 0 = 1025/(2048*G) ∧ top G π = 1033/(2048*G) ∧
    top G π - top G 0 = 1/(256*G) ∧ top G 0 < top G π := by
  obtain ⟨e₁,e₂,e₃,e₄,_⟩ := events
  rw [top,top,model,equator (pos 0),equator (pos π),deriv_a,e₁,e₂,e₃,e₄]
  unfold peak
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp <;> norm_num

def datum {I S : Type*} (tag : ℝ → I) (scale : ℝ → Prop → S) (t : ℝ) :=
  (tag t,scale (a t) (0 < deriv a t))

theorem same {I S : Type*} {tag : ℝ → I} (ht : ∀ t u, tag t = tag u)
    (scale : ℝ → Prop → S) : datum tag scale 0 = datum tag scale π := by
  obtain ⟨e₁,e₂,_,_,e₃,e₄,_⟩ := events
  rw [datum,datum,ht 0 π,e₁,e₂,eq_true e₃,eq_true e₄]

theorem pair_bound (x y z : ℝ) :
    (y-x)/2 ≤ max |x-z| |y-z| ∧
    (x ≤ y → max |x-(x+y)/2| |y-(x+y)/2| = (y-x)/2) := by
  constructor
  · have hl := le_max_left |x-z| |y-z|
    have hr := le_max_right |x-z| |y-z|
    linarith [le_abs_self (y-z),neg_le_abs (x-z)]
  · intro h
    rw [abs_of_nonpos (by linarith : x-(x+y)/2 ≤ 0),
      abs_of_nonneg (by linarith : 0 ≤ y-(x+y)/2)]
    rw [show -(x-(x+y)/2) = y-(x+y)/2 by ring,max_self]
    ring

/-- Sharp for this pair, not a minimax assertion over an entire cycle. -/
theorem error_bound (hg : 0 < G) {I S : Type*} {tag : ℝ → I}
    (ht : ∀ t u, tag t = tag u) (scale : ℝ → Prop → S) (F : I × S → ℝ) :
    let m := (top G 0 + top G π)/2
    1/(512*G) ≤ max |top G 0 - F (datum tag scale 0)| |top G π - F (datum tag scale π)| ∧
    max |top G 0 - m| |top G π - m| = 1/(512*G) := by
  obtain ⟨_,_,h,h'⟩ := gap hg
  have e : 1/(512*G) = (top G π - top G 0)/2 := by rw [h]; ring
  dsimp only
  rw [same ht scale,e]
  exact ⟨(pair_bound _ _ _).1,(pair_bound _ _ 0).2 h'.le⟩

theorem impossible (hg : 0 < G) {I S : Type*} {tag : ℝ → I}
    (ht : ∀ t u, tag t = tag u) (scale : ℝ → Prop → S) :
    ¬ ∃ F : I × S → ℝ, ∀ t, top G t = F (datum tag scale t) := by
  rintro ⟨F,h⟩
  have he := (gap hg).2.2.2.ne
  exact he ((h 0).trans ((congrArg F (same ht scale)).trans (h π).symm))

def shape (χ : ℝ) := sin χ ^ 3

theorem rescale (G t : ℝ) : model.mass G t = fun χ => top G t * shape χ := by
  funext χ
  rw [top,model,equator (pos t),profile (pos t)]
  rfl

/-- A whole-slice rule may also use the intrinsic geometry. We only
need homogeneity along a single ray of profiles at the unit metric. -/
theorem whole (hg : 0 < G) {I S : Type*} {tag : ℝ → I}
    (ht : ∀ t u, tag t = tag u) (scale : ℝ → Prop → S)
    (H : ℝ → (ℝ → ℝ) → ℝ)
    (hh : ∀ c : ℝ, 0 < c → H 1 (fun χ => c * shape χ) = c * H 1 shape)
    (hn : H 1 shape ≠ 0) :
    ¬ ∃ F : I × S → ℝ, ∀ t, H (a t) (model.mass G t) = F (datum tag scale t) := by
  rintro ⟨F,h⟩
  obtain ⟨h₀,_,_,hne⟩ := gap hg
  have hpos : 0 < top G 0 := by rw [h₀]; positivity
  have e := (h 0).trans ((congrArg F (same ht scale)).trans (h π).symm)
  rw [events.1,events.2.1,rescale,rescale G π,hh _ hpos,hh _ (hpos.trans hne)] at e
  exact hne.ne (mul_right_cancel₀ hn e)

/-- At fixed G, knowing speed squared as well as size closes this example. -/
theorem completed (G t : ℝ) :
    top G t = a t * (1+(deriv a t)^2)/(2*G) := equator (pos t) G

end SymmetryOrder.Radial.ScalarCycle
