import Mathlib

/-- Finch's recurrence (eq:recurrence) over 𝔽₃ with lag `k`, positive indices:
`x_1 = ⋯ = x_{k-1} = 0`, `x_k = 1`, `x_n = x_{n-1} + x_{n-k}^2` for `n ≥ k+1`.
(The value at index 0 is irrelevant and never used by the recurrence for `k ≥ 1`.) -/
def finchSeq (k n : ℕ) : ZMod 3 :=
  if n < k then 0
  else if n = k then 1
  else if hk : 0 < k then finchSeq k (n - 1) + (finchSeq k (n - k)) ^ 2
  else 0
termination_by n
decreasing_by all_goals omega

/-- Finch's Definition 15 (eq:run): a run with `g ≥ 1` gaps starting at `r ≥ k+1`:
`x_{r+i} = 0 ↔ i ≡ 0 (mod 4)` for `0 ≤ i ≤ 4g`. -/
def IsRun (k r g : ℕ) : Prop :=
  k + 1 ≤ r ∧ 1 ≤ g ∧ ∀ i, i ≤ 4 * g → (finchSeq k (r + i) = 0 ↔ i % 4 = 0)

def wishpool_target_prop : Prop :=
  -- maximum number of gaps at k = 61 is exactly ten
  IsGreatest {g : ℕ | ∃ r, IsRun 61 r g} 10 ∧
  -- in particular the bound ⌊(61-1)/4⌋ = 15 is not attained
  (¬ ∃ r, IsRun 61 r 15) ∧
  -- least eventual period is 8946
  IsLeast {p : ℕ | 0 < p ∧ ∃ μ : ℕ, ∀ n, μ < n → finchSeq 61 (n + p) = finchSeq 61 n} 8946 ∧
  -- least μ ≥ 0 with x_{n+8946} = x_n for all n > μ is 739
  IsLeast {μ : ℕ | ∀ n, μ < n → finchSeq 61 (n + 8946) = finchSeq 61 n} 739 ∧
  -- ten-gap runs start exactly at 2780 + 8946 m, m ≥ 0
  (∀ r : ℕ, IsRun 61 r 10 ↔ ∃ m : ℕ, r = 2780 + 8946 * m)
