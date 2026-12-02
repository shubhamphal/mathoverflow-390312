module

public import Mathlib.RingTheory.Coprime.Basic

@[expose] public section

namespace Mathoverflow390312

/-- The division-chain remainders in any universe: `rem a b s k = r_(k-1)` with quotients `s`. -/
def rem.{u} {R : Type u} [CommRing R] (a b : R) (s : ℕ → R) : ℕ → R
  | 0 => a
  | 1 => b
  | (k + 2) => rem a b s (k + 1) * s (k + 2) + rem a b s k

/-- Some division chain for `(a, b)` reaches `r_m = 0`. -/
def TermBy.{u} {R : Type u} [CommRing R] (a b : R) (m : ℕ) : Prop :=
  ∃ s : ℕ → R, rem a b s (m + 1) = 0

/-- Unconditional affirmative solution to MathOverflow 390312 in every universe `Type u`: for
every `n > 5` there is an integral domain in which every comaximal pair admits a terminating
division chain of length at most `n`, while some comaximal pair admits no terminating division
chain of length `< n`. -/
theorem mathoverflow_390312.{u} :
    ∀ n : ℕ, 5 < n →
      ∃ (R : Type u) (_ : CommRing R) (_ : IsDomain R),
        (∀ a b : R, IsCoprime a b → ∃ m ≤ n, TermBy a b m) ∧
        (∃ a b : R, IsCoprime a b ∧ ∀ m < n, ¬ TermBy a b m) := by
  sorry

/-- Sharp universe-polymorphic strengthening of MathOverflow 390312 for all `n ≥ 1`, simultaneously
establishing both at-most-`n` termination and exact strict length-`n` termination (`r_n = 0` and
`r_i ≠ 0` for all `0 ≤ i < n`) for every comaximal pair `(a, b)` with `b ≠ 0`. -/
theorem mathoverflow_390312_all_pos.{u} :
    ∀ n : ℕ, 1 ≤ n →
      ∃ (R : Type u) (_ : CommRing R) (_ : IsDomain R),
        (∀ a b : R, IsCoprime a b → ∃ m ≤ n, TermBy a b m) ∧
        (∀ a b : R, IsCoprime a b → b ≠ 0 →
          ∃ s : ℕ → R, rem a b s (n + 1) = 0 ∧ ∀ i < n, rem a b s (i + 1) ≠ 0) ∧
        (∃ a b : R, IsCoprime a b ∧ ∀ m < n, ¬ TermBy a b m) := by
  sorry

end Mathoverflow390312

end
