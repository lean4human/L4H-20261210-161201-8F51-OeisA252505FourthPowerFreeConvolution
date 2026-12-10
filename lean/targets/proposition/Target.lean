import Mathlib

open Finset ArithmeticFunction

private def FourthPowerFree (d : ℕ) : Prop :=
  ∀ p : ℕ, p.Prime → ¬ p ^ 4 ∣ d

private noncomputable def a (n : ℕ) : ℤ := by
  classical
  exact ((n.divisors.filter (fun d => FourthPowerFree d)).card : ℤ)

private def UnitFractionPair (n : ℕ) (xy : ℕ × ℕ) : Prop :=
  0 < xy.1 ∧ 0 < xy.2 ∧ xy.1 ≤ xy.2 ∧
    (1 / (n : ℚ) = 1 / (xy.1 : ℚ) + 1 / (xy.2 : ℚ))

private noncomputable def b (n : ℕ) : ℤ :=
  (Nat.card {xy : ℕ × ℕ // UnitFractionPair n xy} : ℤ)

private def tau (n : ℕ) : ℕ := n.divisors.card

private noncomputable def h (n : ℕ) : ℤ :=
  ∑ d ∈ n.divisors, (⌈(tau d : ℚ) / 2⌉₊ : ℤ)

private noncomputable def g (n : ℕ) : ℤ := h n % 2

private theorem g_one : g 1 = 1 := by
  have hc : ⌈(1 : ℚ) / 2⌉₊ = 1 := (Nat.ceil_eq_iff (by decide)).mpr (by norm_num)
  norm_num [g, h, tau, hc]

private noncomputable def gFunction : ArithmeticFunction ℤ :=
  ⟨g, by simp [g, h]⟩

private noncomputable def gOneInvertible : Invertible (gFunction 1) := by
  have he : gFunction 1 = 1 := g_one
  rw [he]
  exact invertibleOne

private noncomputable def c (n : ℕ) : ℤ :=
  ArithmeticFunction.dirichletInverse gFunction gOneInvertible n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → a n = ∑ d ∈ n.divisors, b d * c (n / d)
