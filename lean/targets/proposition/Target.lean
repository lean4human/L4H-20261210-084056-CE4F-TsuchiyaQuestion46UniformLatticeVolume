import Mathlib

open MeasureTheory PowerSeries
open scoped Pointwise

noncomputable def Tsuchiya46.realPoint {d : ℕ} (z : Fin d → ℤ) : Fin d → ℝ :=
  fun i => (z i : ℝ)

noncomputable def Tsuchiya46.realGenerators {d : ℕ} (vertices : Finset (Fin d → ℤ)) :
    Set (Fin d → ℝ) :=
  Tsuchiya46.realPoint '' (vertices : Set (Fin d → ℤ))

noncomputable def Tsuchiya46.carrier {d : ℕ} (vertices : Finset (Fin d → ℤ)) :
    Set (Fin d → ℝ) :=
  convexHull ℝ (Tsuchiya46.realGenerators vertices)

noncomputable def Tsuchiya46.ehrhartCount {d : ℕ} (P : Set (Fin d → ℝ)) (m : ℕ) : ℕ :=
  Nat.card {z : Fin d → ℤ // Tsuchiya46.realPoint z ∈ (m : ℝ) • P}

/-- The numerator of the Ehrhart series of a full-dimensional lattice polytope. -/
noncomputable def Tsuchiya46.hStar {d : ℕ} (P : Set (Fin d → ℝ)) : PowerSeries ℤ :=
  (PowerSeries.mk fun m => (Tsuchiya46.ehrhartCount P m : ℤ)) * (1 - X) ^ (d + 1)

noncomputable def Tsuchiya46.standardPoints (d : ℕ) : Fin (d + 1) → (Fin d → ℝ) :=
  Fin.cases 0 (fun i => Pi.single i 1)

noncomputable def Tsuchiya46.standardSimplex (d : ℕ) : Set (Fin d → ℝ) :=
  convexHull ℝ (Set.range (Tsuchiya46.standardPoints d))

/-- Volume in affine-lattice coordinates, normalized by the standard lattice simplex. -/
noncomputable def Tsuchiya46.normalizedVolume {d : ℕ} (P : Set (Fin d → ℝ)) : ℝ :=
  (volume P).toReal / (volume (Tsuchiya46.standardSimplex d)).toReal

/-- Tsuchiya's Question 4.6 in arXiv:2610.35287v1, p. 16. -/
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ (d : ℕ) (vertices : Finset (Fin d → ℤ)),
      affineSpan ℝ (Tsuchiya46.realGenerators vertices) = ⊤ →
      ∀ (a b k : ℕ), 1 ≤ a → 2 ≤ b → 2 ≤ k →
        Tsuchiya46.hStar (Tsuchiya46.carrier vertices) =
          1 + C (a : ℤ) * X ^ k + C (b : ℤ) * X ^ (2 * k) →
        Tsuchiya46.normalizedVolume (Tsuchiya46.carrier vertices) ≤ c * ((b : ℝ) + 1)
