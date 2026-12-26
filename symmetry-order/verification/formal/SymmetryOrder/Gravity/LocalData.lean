import SymmetryOrder.Gravity.Streams

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Physical locality and arbitrarily massive standard continuations

All clocks use the center as their reference. Agreement in a neighborhood
of a bounded region gives equality of the local metric, density, pressure,
gyro and curvature data, including the integrated clock.
-/

namespace Shell.Stream

def C (e : Bits) := (family e).cluster
def lapseRate (e : Bits) (r : ℝ) :=
  (C e).u (r^3)/(r*(1-2*(C e).u (r^3)))
def clock (e : Bits) (r : ℝ) := ∫ s in (0:ℝ)..r, lapseRate e s

lemma cube {r : ℝ} (hr : 0 < r) : radius (r^3) = r :=
  (show Odd 3 by decide).pow_injective (radius_cube (pow_nonneg hr.le _))

lemma rate_cont (e : Bits) : ContinuousOn (lapseRate e) (Ici 0) := by
  intro r hr
  rcases (show (0:ℝ) ≤ r from hr).eq_or_lt with h|h
  · subst r
    have hz : lapseRate e =ᶠ[𝓝[≥] 0] (fun _ => 0) := by
      filter_upwards [self_mem_nhdsWithin,(gt_mem_nhds (by norm_num : (0:ℝ) < 7)).filter_mono
        nhdsWithin_le_nhds] with y hy h7
      rcases (show (0:ℝ) ≤ y from hy).eq_or_lt with hy'|hy'
      · subst y; simp [lapseRate]
      have hu : (C e).u (y^3) = 0 := by
        change 1*((family e).f (radius (y^3))/16)/radius (y^3) = 0
        rw [cube hy',(family e).zero h7.le]
        ring
      simp [lapseRate,hu]
    exact continuousWithinAt_const.congr_of_eventuallyEq hz (by simp [lapseRate])
  have hh : ContinuousWithinAt (fun y : ℝ => (C e).u (y^3)) (Ici 0) r :=
    ((family e).regular_center.comp (continuousOn_id.pow 3)
      (fun _ h => pow_nonneg (show (0:ℝ) ≤ _ from h) _)) r hr
  exact hh.div (continuousWithinAt_id.mul (continuousWithinAt_const.sub
    (continuousWithinAt_const.mul hh))) (mul_ne_zero h.ne'
      (show 1-2*(C e).u (r^3) ≠ 0 by linarith [(C e).u_lt (pow_pos h 3)]))

theorem clock_d (e : Bits) {r : ℝ} (h : 0 < r) :
    HasDerivAt (clock e) (lapseRate e r) r := by
  have hc := rate_cont e
  have ht := hc.continuousAt (Ici_mem_nhds h)
  apply intervalIntegral.integral_hasDerivAt_right _ _ ht
  · exact (hc.mono (by rw [uIcc_of_le h.le]; exact Icc_subset_Ici_self)).intervalIntegrable
  · exact (hc.mono Ioi_subset_Ici_self).stronglyMeasurableAtFilter isOpen_Ioi r h

def readings (e : Bits) (r : ℝ) :=
  let x := r^3
  ((C e).m x,(C e).p x,(C e).q x,(C e).dq x,(C e).rho x,
    (C e).tangentialPressure x,(C e).A x,(C e).B x,(C e).spinSq x,exp (clock e r))

def Same (e d : Bits) (a : ℝ) := ∀ r ∈ Ico (0:ℝ) a, readings e r = readings d r

def Prefix (e d : Bits) (n : ℕ) := ∀ j < n, e j = d j

lemma agree_shape {e d : Bits} {n : ℕ} (h : Prefix e d n) {r : ℝ} (hr : r ≤ R n) :
    (family e).f r = (family d).f r := by
  rw [(family e).finite_at (j := n) hr,(family d).finite_at (j := n) hr]
  congr 1
  exact Finset.sum_congr rfl (fun j hj => by
    simp [family,bit,h j (Finset.mem_range.mp hj)])

lemma equal_fields {e d : Bits} {n : ℕ} (h : Prefix e d n) {r : ℝ} (hr : r < R n)
    (hr0 : 0 ≤ r) :
    (C e).m (r^3) = (C d).m (r^3) ∧ (C e).p (r^3) = (C d).p (r^3) := by
  have hd : (family e).f =ᶠ[𝓝 r] (family d).f :=
    (gt_mem_nhds hr).mono (fun _ hy => agree_shape h hy.le)
  have hc : radius (r^3) = r :=
    (show Odd 3 by decide).pow_injective (radius_cube (pow_nonneg hr0 _))
  change (family e).m (r^3) = (family d).m (r^3) ∧ (family e).p (r^3) = (family d).p (r^3)
  rw [Tower.m,Tower.m,Tower.p,Tower.p,hc,hd.self_of_nhds,hd.deriv_eq]
  exact ⟨rfl,rfl⟩

lemma same_inside {e d : Bits} {n : ℕ} (h : Prefix e d n) : Same e d (R n) := by
  intro r hr
  have he : clock e r = clock d r := by
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hr.1]
    intro y hy
    have hm := (equal_fields h (hy.2.trans_lt hr.2) hy.1).1
    simp only [lapseRate,Cluster.u,hm]
  obtain ⟨hm,hp⟩ := equal_fields h hr.2 hr.1
  simp only [readings,Cluster.q,Cluster.dq,Cluster.u,Cluster.rho,Cluster.tangentialPressure,
    Cluster.A,Cluster.B,Cluster.spinSq,Cluster.speedSq,hm,hp,he]

def stop (e : Bits) (n k j : ℕ) := if j < n then e j else decide (j < n+k)
def value (e : Bits) (n : ℕ) := (1+∑ j ∈ Finset.range n, bit e j)/16
def Standard (e : Bits) (M : ℝ) :=
  0 < M ∧ ∀ᶠ x : ℝ in atTop, (C e).m x = M

theorem standard {e : Bits} {n : ℕ} (h : ∀ j ≥ n, e j = false) :
    Standard e (value e n) := by
  have hs : 0 ≤ ∑ i ∈ Finset.range n, bit e i := Finset.sum_nonneg (fun i _ => (bit_range e i).1)
  refine ⟨by unfold value; positivity,?_⟩
  filter_upwards [radius_infty.eventually (eventually_ge_atTop (8*R n))] with x hx
  have hr : 8 ≤ radius x := by linarith [big n]
  change (family e).f (radius x) / 16 = _
  rw [Tower.f,step_to one_pos (show 7+1 ≤ radius x by linarith),
    tsum_eq_sum (s := Finset.range n) (by
      intro b hb
      simp [family,bit,h b (not_lt.mp (mt Finset.mem_range.mpr hb))])]
  unfold value
  congr 2
  apply Finset.sum_congr rfl
  intro i hi
  have hk : R i ≤ R n := (family e).strict.monotone (Finset.mem_range.mp hi).le
  have he := right (j := i) (r := radius x) (by linarith)
  simp [family,he]

theorem standard_mass {e : Bits} {M : ℝ} (h : Standard e M) :
    (C e).energy = ENNReal.ofReal M :=
  (C e).energy_of_limit (tendsto_const_nhds.congr' (h.2.mono fun _ hx => hx.symm))

theorem continuation (e : Bits) (n k : ℕ) :
    Standard (stop e n k) (value (stop e n k) (n+k)) ∧
    (k:ℝ)/16 < value (stop e n k) (n+k) := by
  constructor
  · apply standard
    intro j hj
    simp [stop,show ¬j < n by omega,not_lt.mpr hj]
  · have hp : ∀ j ∈ Finset.range k, bit (stop e n k) (n+j) = 1 := by
      intro j hj
      simp [bit,stop,Finset.mem_range.mp hj]
    have hb := Finset.sum_nonneg (s := Finset.range n)
      (fun j _ => (bit_range (stop e n k) j).1)
    rw [value,Finset.sum_range_add,Finset.sum_congr rfl hp,Finset.sum_const,Finset.card_range,
      nsmul_eq_mul,mul_one]
    linarith

end Shell.Stream

end SymmetryOrder.Radial

end
