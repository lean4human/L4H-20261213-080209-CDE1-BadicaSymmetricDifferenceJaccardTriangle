-- trureturing-ref: d0c8915c554a5623badd67533bcf3850785be683
import Target
import D5.S3.Combinatorics.Lattices.BadicaSymmetricDifferenceRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro extension
  apply D5.S3.Combinatorics.Lattices.BadicaSymmetricDifferenceRefutation.result
  intro L lattice boundedOrder decEq f _ hNonnegative hPositive hMonotone hSubmodular hZero hChoice
  exact @extension L lattice (inferInstance : OrderBot L) decEq f
    hNonnegative hPositive hMonotone hSubmodular hZero hChoice
