import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n p : ℕ),
    5 ≤ n →
    Nat.Prime p →
    p ≤ n →
    (∀ q : ℕ, Nat.Prime q → q ≤ n → q ≤ p) →
    IsLeast {k : ℕ | Nat.lcmUpto n ∣ Nat.factorial k} p
