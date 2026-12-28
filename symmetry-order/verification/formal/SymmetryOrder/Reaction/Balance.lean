import SymmetryOrder.Reaction.Five
import SymmetryOrder.Intrinsic.Principal

noncomputable section

open Real

namespace SymmetryOrder.Reaction

open Rate Intrinsic

/-!
# A later receiver with only a stored structural reference

Both couplings are nonzero. Cancellation uses changes in readout
settings on identically prepared samples, never a dynamical removal
of the gravitating apparatus.
-/

structure Pair where
  low : ℝ
  high : ℝ

def Pair.intercept (p : Pair) := (4/p.low-1/p.high)/3

structure Record where
  pos : Pair
  neg : Pair

def Record.signal (w : Record) := max w.pos.intercept w.neg.intercept

def Record.null (w : Record) (i G k e : ℝ) : Prop :=
  0 ≤ e ∧ 1+(k+8*π*G*e)^2 = i*w.signal

def Record.read (w : Record) (i G k : ℝ) :=
  (√(i*w.signal-1)-k)/(8*π*G)

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def pair (P : Experiment V) (s : Sample) (a b : ℝ) : Pair :=
  ⟨symmetry P s a 1 b,symmetry P s a 2 b⟩

def send (P : Experiment V) (s : Sample) (k b : ℝ) : Record :=
  ⟨pair P s k b,pair P s (-k) b⟩

variable {P : Experiment V} {G k : ℝ} (h : 0 < P.I) (s : Sample) (b : ℝ)
    (hk : 0 ≤ k) (hg : 0 < G)

theorem intercept (a : ℝ) :
    (pair P s a b).intercept = (1+(s.trace+a)^2+s.shearCost)/P.I := by
  change (4/symmetry P s a 1 b - 1/symmetry P s a 2 b)/3 = _
  rw [show 4/symmetry P s a 1 b = 4*(1/symmetry P s a 1 b) by ring,
    reciprocal P s,reciprocal P s]
  unfold Sample.price
  ring

include h hk

theorem balanced_signal :
    P.I * (send P s k b).signal = 1 + ((k+|s.trace|)^2+s.shearCost) := by
  have q (a : ℝ) : P.I * (pair P s a b).intercept = 1 + ((s.trace+a)^2+s.shearCost) := by
    rw [intercept,mul_div_cancel₀ _ h.ne',add_assoc]
  simp only [Record.signal,send,mul_max_of_nonneg _ _ h.le,q,max_add_add_left,max_pair hk]

theorem responding : 0 < (send P s k b).signal := by
  apply pos_of_mul_pos_right _ h.le
  rw [balanced_signal h s b hk]
  exact add_pos_of_pos_of_nonneg one_pos (add_nonneg (sq_nonneg _) (spread_nn _))

theorem decoder (G : ℝ) : (send P s k b).read P.I G k = Intrinsic.density G k s.B := by
  rw [Record.read,balanced_signal h s b hk,add_sub_cancel_left]
  rfl

theorem comparison {L : Bank} (tests : Tests L) (e : ℝ) :
    (send P s k b).null P.I G k e ↔ pass L G k s.B e := by
  rw [Record.null,pass,balanced_signal h s b hk,add_right_inj,tests.reference,
    to_trace tests hk]
  rfl

theorem lock {L : Bank} (tests : Tests L) {e : ℝ}
    (test : pass L G k s.B e) (i : ℝ) :
    (send P s k b).null i G k e ↔ i = P.I := by
  have q := (comparison h s b hk tests e).2 test
  rw [Record.null,q.2,and_iff_right q.1,mul_left_inj' (responding h s b hk).ne',eq_comm]

include hg in
theorem calibrated {i : ℝ} (conserved : i = P.I) :
    (send P s k b).read i G k = Intrinsic.density G k s.B ∧
    ∀ e, (send P s k b).null i G k e ↔ e = (send P s k b).read i G k := by
  rw [conserved,decoder h s b hk]
  exact ⟨rfl,fun e => (comparison h s b hk available e).trans
    (Intrinsic.physical hg hk available s.B e)⟩

end SymmetryOrder.Reaction
