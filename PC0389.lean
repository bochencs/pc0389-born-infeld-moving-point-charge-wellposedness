import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Pointwise Born–Infeld calibration. The positive roots are specified by
their squares and signs. The evolution and the trace limits are analytic. -/
namespace BornInfeld

structure V where
  x : ℝ
  y : ℝ
  z : ℝ

def dot (a b : V) := a.x * b.x + a.y * b.y + a.z * b.z
def sq (a : V) := dot a a
def cross (a b : V) : V :=
  ⟨a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x⟩
def diff (r : ℝ) (a : V) (s : ℝ) (b : V) : V :=
  ⟨r*a.x - s*b.x, r*a.y - s*b.y, r*a.z - s*b.z⟩
def form (w a b : V) := (1 - sq w) * dot a b + dot w a * dot w b
def magnetic (D B : V) := sq B + sq (cross D B)

lemma sq_nonneg_v (a : V) : 0 ≤ sq a := by
  unfold sq dot
  exact add_nonneg (add_nonneg (mul_self_nonneg _) (mul_self_nonneg _)) (mul_self_nonneg _)

lemma sq_zero (a : V) : sq a = 0 ↔ a = ⟨0,0,0⟩ := by
  cases a with
  | mk x y z =>
    change x*x + y*y + z*z = 0 ↔ _
    constructor
    · intro e
      have hx : x = 0 := by nlinarith [sq_nonneg y, sq_nonneg z]
      have hy : y = 0 := by nlinarith [sq_nonneg x, sq_nonneg z]
      have hz : z = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
      rw [hx, hy, hz]
    · intro e
      cases e
      ring

lemma form_nonneg (w a : V) (hw : sq w < 1) : 0 ≤ form w a a :=
  add_nonneg (mul_nonneg (sub_nonneg.mpr hw.le) (sq_nonneg_v a)) (mul_self_nonneg _)

lemma form_zero (w a : V) (hw : sq w < 1) (e : form w a a = 0) : a = ⟨0,0,0⟩ := by
  apply (sq_zero a).mp
  apply le_antisymm _ (sq_nonneg_v a)
  apply le_of_mul_le_mul_left _ (sub_pos.mpr hw)
  change (1 - sq w) * sq a + dot w a * dot w a = 0 at e
  linarith [mul_self_nonneg (dot w a)]

lemma lagrange (a b : V) : sq (cross a b) = sq a * sq b - (dot a b)^2 := by
  unfold sq cross dot
  dsimp
  ring

lemma cross_form (w D : V) :
    form w D D = sq D - sq (cross w D) := by
  rw [lagrange]
  unfold form sq
  ring

lemma mag_identity (D B : V) :
    magnetic D B = (1 + sq D) * sq B - (dot D B)^2 := by
  unfold magnetic
  rw [lagrange]
  ring

lemma expand_sq (r s : ℝ) (a b : V) :
    sq (diff r a s b) = r^2 * sq a - 2*r*s*dot a b + s^2 * sq b := by
  unfold sq dot diff
  dsimp
  ring

lemma normal (D B w : V) (r s : ℝ) :
    dot D (diff r B s (cross w D)) = r * dot D B := by
  unfold dot diff cross
  dsimp
  ring

lemma triple (B w D : V) : dot B (cross w D) = dot w (cross D B) := by
  unfold dot cross
  dsimp
  ring

lemma expand_mag (D B w : V) (r s : ℝ) :
    magnetic D (diff r B s (cross w D)) =
      r^2 * magnetic D B - 2*r*s*(1+sq D)*dot w (cross D B)
        + s^2*(1+sq D)*sq (cross w D) := by
  rw [mag_identity, mag_identity, expand_sq, normal, triple]
  ring

lemma mag_squares (D B w : V) (h g s : ℝ)
    (hs : s = 1 + sq D) (hh : h^2 = s + magnetic D B)
    (hg : g^2 = 1 + form w D D) :
    s * (s - g*h)^2 + magnetic D (diff s B h (cross w D)) =
      2*s^2*h*(h - dot w (cross D B) - g) := by
  rw [cross_form] at hg
  rw [expand_mag, ← hs]
  have eq : sq (cross w D) = s - g^2 := by linarith
  rw [eq, show magnetic D B = h^2 - s by linarith]
  ring

lemma pairing (B a : V) (g : ℝ) (z : diff g B 1 a = ⟨0,0,0⟩) :
    g * dot B a = sq a := by
  have e : dot (diff g B 1 a) a = 0 := by rw [z]; simp [dot]
  unfold dot diff at e
  dsimp at e
  unfold sq dot
  linear_combination e

theorem magnetic_support (D B w : V) (h g : ℝ)
    (hp : 0 < h) (gp : 0 < g)
    (hh : h^2 = 1 + sq D + magnetic D B)
    (hg : g^2 = 1 + form w D D) :
    g ≤ h - dot w (cross D B) ∧
    (h - dot w (cross D B) = g ↔ diff g B 1 (cross w D) = ⟨0,0,0⟩) := by
  let s := 1 + sq D
  have sp : 0 < s := by unfold s; linarith [sq_nonneg_v D]
  have cp : 0 < 2*s^2*h := by positivity
  have eq := mag_squares D B w h g s rfl hh hg
  let b := diff s B h (cross w D)
  have bp : 0 ≤ magnetic D b :=
    add_nonneg (sq_nonneg_v b) (sq_nonneg_v (cross D b))
  have mp := mul_nonneg sp.le (sq_nonneg (s - g*h))
  change s * (s - g*h)^2 + magnetic D b = _ at eq
  constructor
  · apply sub_nonneg.mp
    apply nonneg_of_mul_nonneg_right _ cp
    rw [← eq]
    exact add_nonneg mp bp
  constructor
  · intro tight
    rw [tight, sub_self, mul_zero] at eq
    have van : s * (s - g*h)^2 = 0 := by linarith
    have se : s = g*h :=
      sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp van).resolve_left sp.ne'))
    have be : sq b = 0 := by
      unfold magnetic at eq
      linarith [sq_nonneg_v b, sq_nonneg_v (cross D b)]
    apply (sq_zero _).mp
    have scale : sq b = h^2 * sq (diff g B 1 (cross w D)) := by
      unfold b
      rw [expand_sq, expand_sq, se]
      ring
    exact (mul_eq_zero.mp (scale.symm.trans be)).resolve_left (pow_ne_zero _ hp.ne')
  · intro van
    have zero : magnetic D (diff g B 1 (cross w D)) = 0 := by
      rw [van]
      simp [magnetic, sq, dot, cross]
    rw [expand_mag, show 1 + sq D = s from rfl] at zero
    have e := pairing B (cross w D) g van
    rw [triple] at e
    have a : sq (cross w D) = s - g^2 := by
      rw [cross_form] at hg
      unfold s
      linarith
    have t : (g*h)^2 = s^2 := by
      change h^2 = s + magnetic D B at hh
      linear_combination g^2 * hh + zero + 2*s*e + s*a
    have t' : g*h = s := by nlinarith [mul_pos gp hp]
    apply mul_left_cancel₀ gp.ne'
    linarith

lemma expand_form (w D S : V) (f g : ℝ) :
    form w (diff f D g S) (diff f D g S) =
      f^2 * form w D D - 2*f*g*form w D S + g^2 * form w S S := by
  have aux : dot w (diff f D g S) = f * dot w D - g * dot w S := by
    unfold dot diff
    dsimp
    ring
  unfold form
  rw [aux]
  change (1 - sq w) * sq (diff f D g S) + _ = _
  rw [expand_sq]
  unfold sq
  ring

lemma diff_eq (f : ℝ) (hf : 0 < f) (a b : V)
    (e : diff f a f b = ⟨0,0,0⟩) : a = b := by
  cases a with
  | mk x y z =>
    cases b with
    | mk u v w =>
      simp only [diff, V.mk.injEq, sub_eq_zero] at e
      rw [mul_left_cancel₀ hf.ne' e.1, mul_left_cancel₀ hf.ne' e.2.1,
          mul_left_cancel₀ hf.ne' e.2.2]

theorem electric_support (D S w : V) (g f : ℝ) (hw : sq w < 1)
    (gp : 0 < g) (fp : 0 < f)
    (hg : g^2 = 1 + form w D D) (hf : f^2 = 1 + form w S S) :
    1 + form w D S ≤ g*f ∧ (g*f = 1 + form w D S ↔ D = S) := by
  have e : (f-g)^2 + form w (diff f D g S) (diff f D g S) =
      2*g*f*(g*f - (1 + form w D S)) := by
    rw [expand_form]
    linear_combination -f^2 * hg - g^2 * hf
  have nn := form_nonneg w (diff f D g S) hw
  constructor
  · apply sub_nonneg.mp
    apply nonneg_of_mul_nonneg_right _ (show 0 < 2*g*f by positivity)
    rw [← e]
    exact add_nonneg (sq_nonneg _) nn
  constructor
  · intro tight
    rw [tight, sub_self, mul_zero] at e
    have eq : f = g := by nlinarith
    have zero := form_zero w (diff f D g S) hw (by linarith [sq_nonneg (f-g)])
    rw [eq] at zero
    exact diff_eq g gp D S zero
  · rintro rfl
    have eq : f = g := by nlinarith
    rw [eq, ← pow_two, hg]

/-- The calibrated gap multiplied by the positive reference factor f. -/
theorem calibration (D B S w : V) (h g f : ℝ) (hw : sq w < 1)
    (hp : 0 < h) (gp : 0 < g) (fp : 0 < f)
    (hh : h^2 = 1 + sq D + magnetic D B)
    (hg : g^2 = 1 + form w D D) (hf : f^2 = 1 + form w S S) :
    1 + form w D S ≤ (h - dot w (cross D B))*f ∧
    ((h - dot w (cross D B))*f = 1 + form w D S ↔
     D = S ∧ diff g B 1 (cross w D) = ⟨0,0,0⟩) := by
  obtain ⟨a, ea⟩ := magnetic_support D B w h g hp gp hh hg
  obtain ⟨b, eb⟩ := electric_support D S w g f hw gp fp hg hf
  have c := mul_le_mul_of_nonneg_right a fp.le
  refine ⟨b.trans c, ?_⟩
  constructor
  · intro eq
    have mid := le_antisymm (c.trans_eq eq) b
    exact ⟨eb.mp mid, ea.mp (mul_right_cancel₀ fp.ne' (eq.trans mid.symm))⟩
  · rintro ⟨dd, bb⟩
    rw [ea.mpr bb, eb.mpr dd]

/-- Algebra of the energy and momentum flux across a moving sphere.
The first dot product uses E × H, which equals D × B for the constitutive law. -/
theorem flux (E H D B v n : V) :
    dot (cross (diff 1 E (-1) (cross v B)) (diff 1 H 1 (cross v D))) n =
      dot (cross E H) n - (dot E D + dot H B) * dot v n +
        dot v E * dot D n + dot v H * dot B n + dot v (cross D B) * dot v n := by
  unfold dot diff cross
  dsimp
  ring

/-- Strong convexity estimate for the particle. The factor a is inverse gamma. -/
theorem particle_gap (u v : V) (a b : ℝ)
    (ap : 0 < a) (ha : a^2 = 1 - sq u) (hb : b^2 = 1 - sq v) :
    sq (diff 1 u 1 v) / 2 ≤ (1 - dot u v) / a - b := by
  have le : a ≤ 1 := by nlinarith [sq_nonneg_v u]
  have z : sq (diff 1 u 1 v) + (a - b)^2 = 2 * (1 - dot u v - a*b) := by
    rw [expand_sq]
    linear_combination ha + hb
  rw [le_sub_iff_add_le, le_div_iff₀ ap]
  nlinarith [mul_le_mul_of_nonneg_left le (sq_nonneg_v (diff 1 u 1 v)), sq_nonneg (a-b)]

/-- Absorb the exterior translation error, with a = M/2 - C R. -/
lemma absorb {a c x y : ℝ} (ap : 0 < a) (cn : 0 ≤ c) (yn : 0 ≤ y)
    (bound : a*x^2 ≤ c*(x+y)*y) : x ≤ (1 + 2*c/a)*y := by
  have extra : 0 ≤ 2*c/a*y := by positivity
  rcases le_or_gt x y with small | large
  · linarith
  have xp := yn.trans_lt large
  have comp := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (show x+y ≤ 2*x by linarith) cn) yn
  have main : x ≤ 2*c*y/a := by
    apply (le_div_iff₀ ap).mpr
    apply le_of_mul_le_mul_left _ xp
    linarith
  rw [mul_div_right_comm] at main
  linarith

/-- Rigidity for negative bare mass from the three localized estimates.
The functions inside and outside are the differences of integrated
calibration residuals. No differentiability of either integral is used. -/
theorem negative_mass_rigidity {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {q v : ℝ → E} {inside outside : ℝ → ℝ} {M cost c T : ℝ}
    (small : cost < M/2) (cn : 0 ≤ c)
    (path : ContinuousOn q (Set.Icc 0 T))
    (velocity : ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt q (v t) (Set.Ici t) t)
    (start : q 0 = 0)
    (total : ∀ t ∈ Set.Icc 0 T, inside t + outside t ≤ -(M/2)*‖v t‖^2)
    (inner : ∀ t ∈ Set.Icc 0 T, -cost*‖v t‖^2 ≤ inside t)
    (outer : ∀ t ∈ Set.Icc 0 T, -c*(‖v t‖+‖q t‖)*‖q t‖ ≤ outside t) :
    ∀ t ∈ Set.Icc 0 T, q t = 0 ∧ v t = 0 := by
  have bound : ∀ t ∈ Set.Icc 0 T, ‖v t‖ ≤ (1 + 2*c/(M/2-cost))*‖q t‖ := by
    intro t ht
    apply absorb (sub_pos.mpr small) cn (norm_nonneg (q t))
    linarith [total t ht, inner t ht, outer t ht]
  have rigid := eq_zero_of_abs_deriv_le_mul_abs_self_of_eq_zero_right
    path velocity start (fun t ht => bound t (Set.Ico_subset_Icc_self ht))
  intro t ht
  refine ⟨rigid t ht, norm_le_zero_iff.mp ?_⟩
  simpa only [rigid t ht, norm_zero, mul_zero] using bound t ht

#print axioms calibration
#print axioms flux
#print axioms particle_gap
#print axioms negative_mass_rigidity

end BornInfeld
