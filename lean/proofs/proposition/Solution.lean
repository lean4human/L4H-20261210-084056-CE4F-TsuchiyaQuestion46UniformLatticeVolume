-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Geometry.Ehrhart.TsuchiyaQuestion46

open D5.S3.Combinatorics.Geometry.Ehrhart.SimplexHeightGroup

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨14, by norm_num, ?_⟩
  intro d vertices hSpan a b k _ha hb hk hNumerator
  let P : LatticePolytope d := ⟨vertices, hSpan⟩
  change hStar d (ehrhart P.carrier) =
    1 + PowerSeries.C (a : ℤ) * PowerSeries.X ^ k +
      PowerSeries.C (b : ℤ) * PowerSeries.X ^ (2 * k) at hNumerator
  change normalizedVolume P.carrier ≤ (14 : ℝ) * ((b : ℝ) + 1)
  exact (tsuchiya_question_4_6 P a b k (Or.inl hk) hNumerator).2 (Or.inl hb)
