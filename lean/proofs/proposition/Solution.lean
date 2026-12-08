-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Arith.Congruence.BalaA363412
import Mathlib.Data.Nat.Prime.Int

open D5.S3.Arith.Congruence

private theorem balaA363412_nonzero_witness (p : ℕ) (hp : p.Prime) :
    ∃ n : ℕ, BalaA363411.b n ≠ 0 ∧ (p : ℤ) ∣ BalaA363411.b n := by
  by_cases hp2 : p = 2
  · subst p
    exact ⟨3, by decide, by decide⟩
  by_cases hp3 : p = 3
  · subst p
    exact ⟨2, by decide, by decide⟩
  have hpMod3 : p % 3 ≠ 0 := by
    intro h
    exact hp3 ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp
      (Nat.dvd_of_mod_eq_zero h)).symm
  have hpPos := hp.pos
  let n := if p % 3 = 1 then 2 * p - 1 else p - 1
  have hnMod3 : n % 3 = 1 := by
    dsimp [n]
    split <;> omega
  have hnDvd : p ∣ n + 1 := by
    dsimp [n]
    split
    · have hn : 2 * p - 1 + 1 = 2 * p := by omega
      rw [hn]
      exact dvd_mul_left p 2
    · have hn : p - 1 + 1 = p := by omega
      rw [hn]
  have hnDvdInt : (p : ℤ) ∣ (n : ℤ) + 1 := by exact_mod_cast hnDvd
  have hreflect := (BalaA363412.reflection_congruences n).2
  have hdouble : (p : ℤ) ∣ 2 * BalaA363411.b n := by
    have hdiff := dvd_trans (dvd_mul_of_dvd_right hnDvdInt (3 : ℤ)) hreflect
    have hprod := dvd_mul_of_dvd_right hnDvdInt (n : ℤ)
    simpa using dvd_add hdiff hprod
  have hpNotDvd2 : ¬ (p : ℤ) ∣ (2 : ℤ) := by
    intro h
    have hnat : p ∣ 2 := by exact_mod_cast h
    exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp hnat)
  refine ⟨n, ?_, ((Nat.prime_iff_prime_int.mp hp).dvd_mul.mp hdouble).resolve_left hpNotDvd2⟩
  have hn : n = 3 * (n / 3) + 1 := by omega
  intro hzero
  have hdvd : (3 : ℤ) ∣ BalaA363411.b n := hzero ▸ dvd_zero _
  rw [hn] at hdvd
  exact BalaA363412.result (n / 3) hdvd

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp
  obtain ⟨n, _, hdvd⟩ := balaA363412_nonzero_witness p hp
  exact ⟨n, hdvd⟩
