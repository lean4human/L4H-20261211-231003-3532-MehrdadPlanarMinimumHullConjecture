import Mathlib

open scoped BigOperators Pointwise

def wishpool_target_prop : Prop :=
  let embed (p : ℤ × ℤ) : ℝ × ℝ := ((p.1 : ℝ), (p.2 : ℝ))
  let isCore (n : ℕ) (S : Finset (ℤ × ℤ)) : Prop :=
    S.Nonempty ∧
      ∀ p ∈ S, 2 * n * n + 2 * n + 1 ≤
        (S.filter fun q =>
          max (q.1 - p.1).natAbs (q.2 - p.2).natAbs ≤ n).card
  ∀ n : ℕ, 3 ≤ n →
    let directions : Finset (ℤ × ℤ) :=
      ((Finset.Icc (0 : ℤ) (n : ℤ)) ×ˢ Finset.Icc (-(n : ℤ)) (n : ℤ)).filter fun d =>
        (0 < d.1 ∨ 0 < d.2) ∧ d.1.natAbs.Coprime d.2.natAbs
    let generator (d : ℤ × ℤ) : ℤ × ℤ :=
      (n / max d.1.natAbs d.2.natAbs : ℕ) • d
    let hull : Set (ℝ × ℝ) :=
      ∑ d ∈ directions, segment ℝ 0 (embed (generator d))
    ∃ S : Finset (ℤ × ℤ), ∃ t : ℤ × ℤ,
      isCore n S ∧
        convexHull ℝ (embed '' (↑S : Set (ℤ × ℤ))) = {embed t} + hull ∧
          ∀ T : Finset (ℤ × ℤ), isCore n T → S.card ≤ T.card
