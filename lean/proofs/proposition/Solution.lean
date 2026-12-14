-- trureturing-ref: ba809f97beca3b9ea5a4141ecc4b077887db519b
import Target
import D5.S1.Words.LatticePaths.CourtielConjecture21Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S1.Words.LatticePaths.CourtielConjecture21Refutation.claim
  exact D5.S1.Words.LatticePaths.CourtielConjecture21Refutation.result
