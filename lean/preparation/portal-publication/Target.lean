import Mathlib

open PowerSeries
open scoped BigOperators

/-- Ordinary power series terms of the coefficientwise Laurent identity. -/
noncomputable def hannaA379204Term (A : PowerSeries ℤ) (m : ℤ) : PowerSeries ℤ :=
  if 0 ≤ m then A ^ m.toNat * (A ^ m.toNat + 4) ^ (m.toNat + 1)
  else if m = -1 then 0
  else A ^ ((m.natAbs - 1) ^ 2 - 1) *
    invOfUnit (1 + 4 * A ^ m.natAbs) 1 ^ (m.natAbs - 1)

/-- Evenness for every index above one of the normalized series in OEIS A379204. -/
def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ, constantCoeff A = 0 → coeff 1 A = 1 →
    (∀ N : ℕ, coeff N A = coeff N (X + X * A *
      ∑ m ∈ Finset.Icc (-(N : ℤ) - 2) (N : ℤ), hannaA379204Term A m)) →
    ∀ n : ℕ, 1 < n → Even (coeff n A)
