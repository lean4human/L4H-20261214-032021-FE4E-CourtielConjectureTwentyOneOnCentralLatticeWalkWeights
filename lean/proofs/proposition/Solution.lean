-- trureturing-ref: ba809f97beca3b9ea5a4141ecc4b077887db519b
import Target
import D5.S1.Words.LatticePaths.CourtielConjecture21Refutation

open D5.S1.Words.LatticePaths.CourtielConjecture21Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  intro d S weight hp α β hs
  apply h d S weight hp α β
  intro exponent n
  have he := hs exponent n
  unfold coefficient at he
  convert he using 2
  · rename_i f hf
    by_cases hlegal : Legal 0 (List.ofFn f) ∧
        endpoint 0 (List.ofFn f) = (fun i => (exponent i : ℤ))
    · simp only [Legal, vertices, InOrthant, endpoint] at hlegal ⊢
      simp only [hlegal, walkWeight]
    · simp only [Legal, vertices, InOrthant, endpoint] at hlegal ⊢
      simp only [hlegal, ite_false]
  · apply Finset.sum_congr rfl
    intro f hf
    by_cases hlegal : Legal 0 (List.ofFn f) ∧
        endpoint 0 (List.ofFn f) = (fun i => (exponent i : ℤ))
    · simp only [Legal, vertices, InOrthant, endpoint] at hlegal ⊢
      simp only [hlegal, walkWeight]
    · simp only [Legal, vertices, InOrthant, endpoint] at hlegal ⊢
      simp only [hlegal, ite_false]
