import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Interval

abbrev BKTLattice (d : ℕ) := Fin d → ℤ

/-- The integer box whose coordinates run from 1 through n. -/
def bktBox (n d : ℕ) : Finset (BKTLattice d) :=
  Fintype.piFinset (fun _ : Fin d => Finset.Icc (1 : ℤ) (n : ℤ))

/-- Each lattice point belongs to a unique translate of S indexed by T. -/
def bktTiles {d : ℕ} (S : Finset (BKTLattice d)) : Prop :=
  ∃ T : Set (BKTLattice d), ∀ x : BKTLattice d,
    ∃! z, z ∈ T ∧ x - z ∈ S

/-- The number of subsets of the box that tile the whole lattice. -/
noncomputable def bktTileCount (n d : ℕ) : ℕ := by
  classical
  exact ((bktBox n d).powerset.filter fun S => bktTiles S).card

/-- Benjamini, Kozma and Tzalik, Conjecture 6, with exponent d - 1. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 1 ≤ d →
    ∃ K : ℝ, 0 < K ∧ ∃ N : ℕ, 1 ≤ N ∧
      ∀ n : ℕ, N ≤ n →
        (bktTileCount n d : ℝ) ≤
          K * (n : ℝ) ^ (d - 1 : ℕ) * (3 : ℝ) ^ (((n : ℝ) ^ d) / 3)
