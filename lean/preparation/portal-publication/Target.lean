import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.RingTheory.PowerSeries.Inverse

open PowerSeries

/-- The physicists' Hermite polynomial of order `k` over the rationals. -/
noncomputable def a381737Hermite (k : ℕ) : Polynomial ℚ :=
  ∑ r ∈ Finset.range (k / 2 + 1), Polynomial.monomial (k - 2 * r)
    ((-1 : ℚ) ^ r * k.factorial * 2 ^ (k - 2 * r) /
      (r.factorial * (k - 2 * r).factorial))

/-- Absolute maximality among all coefficients from degree zero through `k`. -/
def a381737IsAbsMax (k j : ℕ) : Prop :=
  j ≤ k ∧ ∀ i, i ≤ k →
    |(a381737Hermite k).coeff i| ≤ |(a381737Hermite k).coeff j|

def a381737HasExactlyTwo (k : ℕ) : Prop :=
  ∃ u v : ℕ, u < v ∧ ∀ j : ℕ, a381737IsAbsMax k j ↔ j = u ∨ j = v

noncomputable def a381737Numerator : ℚ⟦X⟧ :=
  8 * X + 5 * X ^ 2 + 5 * X ^ 3 - X ^ 4 - X ^ 5

noncomputable def a381737Denominator : ℚ⟦X⟧ :=
  (1 - X) ^ 3 * (1 + X) ^ 2

/-- OEIS A381737, Conjecture 3, with its one-based enumeration and formal series. -/
def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ,
    (∀ n, 1 ≤ n → 0 < a n) ∧
    (∀ n m, 1 ≤ n → n < m → a n < a m) ∧
    (∀ k, a381737HasExactlyTwo k ↔ ∃! n, 1 ≤ n ∧ a n = k) ∧
    ∃ S : ℚ⟦X⟧, coeff 0 S = 0 ∧
      (∀ n, 1 ≤ n → coeff n S = (a n : ℚ)) ∧
      constantCoeff a381737Denominator = 1 ∧
      S = a381737Numerator * a381737Denominator⁻¹
