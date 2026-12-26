import SymmetryOrder.Rate.WeakField

noncomputable section

open Real Filter
open scoped Topology

namespace SymmetryOrder.Rate.Directions

/-!
# A local calibration that resolves both principal directions

A triple (a,b,c) denotes the symmetric matrix [[a+b,c],[c,a-b]].
k is intrinsic Gaussian curvature in units of the inverse squared
area radius. A flat graph of height (xᵀ Z x)/2 has k = det Z at
its vertex in scaled coordinates. Every Z occurs. No chosen
principal frame, diagonal curvature ansatz or energy is used in
the preparation or readout of a score.
-/

abbrev Form := ℝ × ℝ × ℝ
abbrev Rule := ℝ → Form → Form → ℝ

def det (X : Form) := X.1^2 - X.2.1^2 - X.2.2^2
def pair (X Y : Form) := X.1*Y.1 - X.2.1*Y.2.1 - X.2.2*Y.2.2
def unit : Form := (1,0,0)
def saddle : Form := (0,1,0)
def round (F : Rule) (p q : ℝ) := F 1 (p • unit) (q • unit)
def affine (f : Form → ℝ) : Prop := ∀ X Y : Form, ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
  f ((1-t) • X+t • Y) = (1-t)*f X + t*f Y

structure Tests (G R : ℝ) (F : Rule) : Prop where
  mix : ∀ k Y, affine (fun X => F k X Y)
  swap : ∀ k X Y, F k X Y = F k Y X
  boost : ∀ k X Y, F k ((2:ℝ) • X) ((1/2:ℝ) • Y) = F k X Y
  difference : ∀ k X Y, F k X Y - F k 0 0 = F 1 X Y - F 1 0 0
  flat : ∀ Z, F (det Z) Z (-Z) = 0
  orbit : Tendsto (bench (round F)) (𝓝[>] 0) (𝓝 (R/G))

theorem affine.line {f : Form → ℝ} (h : affine f) (X : Form) :
    blends (fun t : ℝ => f (t • X)) := by
  intro a b t ht hs
  simp only [add_smul,mul_smul]
  exact h _ _ t ht hs

theorem affine.sum {f : Form → ℝ} (h : affine f) (X Y : Form) :
    f (X+Y) = f X + f Y - f 0 := by
  have e := h X Y (1/2) (by norm_num) (by norm_num)
  have a := linear_blend (h.line (X+Y)) (1/2)
  rw [one_smul,zero_smul,smul_add] at a
  rw [show (1:ℝ)-1/2=1/2 by norm_num] at e
  linarith

namespace Tests

variable {F : Rule} {G R : ℝ} (h : Tests G R F)
include h

theorem other (k : ℝ) (X : Form) : affine (F k X) := by
  intro a b t ht hs
  rw [h.swap k X _,h.swap k X a,h.swap k X b]
  exact h.mix k X _ _ _ ht hs

theorem lines (k : ℝ) (X Y : Form) :
    Mixing (fun p q : ℝ => F k (p • X) (q • Y)) := by
  refine ⟨fun q => (h.mix k (q • Y)).line X,fun p => (h.other k (p • X)).line Y,?_⟩
  intro p q
  rw [mul_smul,show q/2=(1/2:ℝ)*q by ring,mul_smul,h.boost]

theorem scalar : Standard G R (round F) := by
  refine ⟨h.lines 1 unit unit,?_,h.orbit⟩
  rw [round,one_smul,neg_smul,one_smul]
  simpa [unit,det] using h.flat unit

theorem axes (k : ℝ) (X : Form) :
    F k X 0 = F k 0 0 ∧ F k 0 X = F k 0 0 := by
  simpa using (h.lines k X X).axes

theorem quadratic (Z : Form) : F 1 Z Z - F 1 0 0 = F (det Z) 0 0 := by
  have u := h.difference (det Z) Z (-Z)
  rw [h.flat] at u
  have e := (h.lines 1 Z Z).product 1 (-1)
  simp only [one_smul,neg_smul,zero_smul] at e
  linarith

theorem scaled (X : Form) (t : ℝ) :
    F (det (t • X)) 0 0 = t^2*F (det X) 0 0 := by
  rw [← h.quadratic,← h.quadratic]
  have e := (h.lines 1 X X).product t t
  simp only [one_smul,zero_smul] at e
  rw [e]
  ring

theorem polar (A B : Form) :
    F 1 (A+B) (A-B) - F 1 0 0 = F (det A) 0 0 - F (det B) 0 0 := by
  rw [sub_eq_add_neg A B]
  have e (X : Form) : F 1 X B + F 1 X (-B) = 2*F 1 0 0 := by
    have u := (h.other 1 X).sum B (-B)
    rw [add_neg_cancel,(h.axes _ _).1] at u
    linarith
  rw [(h.mix 1 _).sum A B,(h.axes _ _).2,(h.other 1 A).sum,
    (h.other 1 B).sum,(h.axes _ A).1,(h.axes _ B).1,h.swap 1 B A]
  linarith [e A,e B,h.quadratic A,h.quadratic B]

theorem parallelogram (A B : Form) :
    F (det (A+B)) 0 0 + F (det (A-B)) 0 0 = 2*(F (det A) 0 0+F (det B) 0 0) := by
  have e (X : Form) : F 1 X B + F 1 X (-B) = 2*F 1 0 0 := by
    have u := (h.other 1 X).sum B (-B)
    rw [add_neg_cancel,(h.axes _ _).1] at u
    linarith
  have u := h.quadratic (A+B)
  rw [(h.mix 1 _).sum A B,(h.axes _ _).2,(h.other 1 A).sum,(h.other 1 B).sum,
    (h.axes _ A).1,(h.axes _ B).1,h.swap 1 B A] at u
  have v := h.quadratic (A-B)
  rw [sub_eq_add_neg A B,(h.mix 1 _).sum A (-B),(h.axes _ _).2,(h.other 1 A).sum,
    (h.other 1 (-B)).sum,(h.axes _ A).1,(h.axes _ (-B)).1,h.swap 1 (-B) A] at v
  have w := h.quadratic (-B)
  rw [show det (-B) = det B by simp [det]] at w
  rw [sub_eq_add_neg A B]
  linarith only [u,v,w,e A,h.quadratic A,h.quadratic B]

theorem intercept (k : ℝ) : F k 0 0 = R/(2*G)*k := by
  have e : F 1 0 0 = R/(2*G) := by simpa [round] using h.scalar.unique 0 0
  have z : F 0 0 0 = 0 := by simpa [det] using h.flat 0
  have s : F (-1) 0 0 = -(R/(2*G)) := by
    have a := h.parallelogram unit saddle
    norm_num [det,unit,saddle] at a
    linarith
  rcases le_total 0 k with hp|hn
  · have a := h.scaled unit (√k)
    simpa [det,unit,sq_sqrt hp,e,mul_comm] using a
  · have a := h.scaled saddle (√(-k))
    simp [det,saddle,sq_sqrt (neg_nonneg.mpr hn),s] at a
    linarith

theorem resolve (k : ℝ) (A B : Form) :
    F k (A+B) (A-B) = R/(2*G)*(k + det A - det B) := by
  have he := h.difference k (A+B) (A-B)
  rw [h.polar,h.intercept,h.intercept,h.intercept] at he
  linarith

theorem unique (k : ℝ) (P Q : Form) :
    F k P Q = R/(2*G)*(k + pair P Q) := by
  let A := (1/2:ℝ) • (P + Q)
  let B := (1/2:ℝ) • (P - Q)
  have he := h.resolve k A B
  rw [show A+B=P by unfold A B; module,show A-B=Q by unfold A B; module] at he
  rw [he]
  simp only [A,B,det,pair,Prod.smul_fst,Prod.smul_snd,Prod.fst_add,Prod.snd_add,
    Prod.fst_sub,Prod.snd_sub,smul_eq_mul]
  ring

end Tests

end SymmetryOrder.Rate.Directions
