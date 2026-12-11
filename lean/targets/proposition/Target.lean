import Mathlib

-- Source "Higher powers": the uniform congruence binom(np, p) ≡ n (mod p^e) for all primes
-- p ≥ 5 and n ≥ 1 fails for every e ≥ 4; witness n = 2, p = 5: [binom(10,5)]_{5^e} = 252 ≠ 2.
def wishpool_target_prop : Prop :=
  ∀ e : ℕ, 4 ≤ e →
    (Nat.choose 10 5 % 5 ^ e = 252) ∧
    ¬ (∀ p : ℕ, p.Prime → 5 ≤ p → ∀ n : ℕ, 1 ≤ n → (n * p).choose p ≡ n [MOD p ^ e])
