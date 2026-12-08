import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Data.Nat.Prime.Defs

/-- The coefficient of `√(-3)` in the product defining OEIS A363412. -/
def balaA363412Term (n : ℕ) : ℤ :=
  (∏ k ∈ Finset.range (n + 1), (⟨1, k⟩ : ℤ√(-3))).im

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → ∃ n : ℕ, (p : ℤ) ∣ balaA363412Term n
