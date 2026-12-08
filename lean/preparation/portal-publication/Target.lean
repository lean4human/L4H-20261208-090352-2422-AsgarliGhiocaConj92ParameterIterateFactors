import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Data.Fintype.Card

/-- The polynomial in the parameter `X` obtained after `n` iterations of
`z ↦ z ^ d + X` starting from `α`. -/
noncomputable def AsgarliGhioca.ParameterIterate {F : Type} [Field F] (d : ℕ) (α : F) :
    ℕ → Polynomial F
  | 0 => Polynomial.C α
  | n + 1 => AsgarliGhioca.ParameterIterate d α n ^ d + Polynomial.X

/-- Asgarli–Ghioca, Conjecture 9.2. Here `F` is the base field of
cardinality `q` and characteristic `ringChar F`. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Fintype F] (d : ℕ), 2 ≤ d →
    (∀ e : ℕ, d ≠ ringChar F ^ e) →
    let q := Fintype.card F
    Nat.Coprime d (q - 1) →
    ∀ (α β : F) (M : ℕ), 0 < M →
      ∃ (n : ℕ), 0 < n ∧
        ∃ g : Polynomial F, Irreducible g ∧
          g ∣ AsgarliGhioca.ParameterIterate d α n - Polynomial.C β ∧
          M < g.natDegree ∧ Nat.Coprime d (q ^ g.natDegree - 1)
