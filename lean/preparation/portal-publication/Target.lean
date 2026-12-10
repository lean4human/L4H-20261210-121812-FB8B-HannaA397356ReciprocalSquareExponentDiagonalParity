import Mathlib

open PowerSeries

def wishpool_target_prop : Prop :=
  ∀ (A R : PowerSeries ℤ),
    R * A = 1 →
    coeff 0 A = 1 →
    coeff 1 A = 1 →
    (∀ m : ℕ, 1 < m → coeff m (R ^ (m ^ 2)) = coeff m (R ^ (m ^ 2 - 1))) →
    ∀ n : ℕ, Odd (coeff n A) ↔ ∃ k : ℕ, n + 1 = 2 ^ k
