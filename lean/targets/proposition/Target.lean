import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ),
    let Point := Fin d → ℤ
    ∀ (S : Finset Point),
      let Step := {s : Point // s ∈ S}
      let inOrthant (point : Point) : Prop :=
        ∀ i, 0 ≤ point i
      let vertices (start : Point) (word : List Step) : List Point :=
        word.scanl (fun point step => point + step.val) start
      let legal (start : Point) (word : List Step) : Prop :=
        ∀ point ∈ vertices start word, inOrthant point
      let endpoint (start : Point) (word : List Step) : Point :=
        word.foldl (fun point step => point + step.val) start
      let walkWeight (weight : Step → ℝ) (word : List Step) : ℝ :=
        (word.map weight).prod
      let coefficient (weight : Step → ℝ) (exponent : Fin d → ℕ) (n : ℕ) : ℝ := by
        classical
        exact Finset.sum Finset.univ fun f : Fin n → Step =>
          let word := List.ofFn f
          if legal 0 word ∧ endpoint 0 word = (fun i => (exponent i : ℤ))
          then walkWeight weight word else 0
      let scalesSeries (weight : Step → ℝ) (α : Fin d → ℝ) (β : ℝ) : Prop :=
        ∀ (exponent : Fin d → ℕ) (n : ℕ),
          coefficient weight exponent n =
            (Finset.prod Finset.univ fun i => α i ^ exponent i) * β ^ n *
              coefficient (fun _ => 1) exponent n
      let central (weight : Step → ℝ) : Prop :=
        ∀ (start : Point) (first second : List Step),
          legal start first → legal start second →
          first.length = second.length → endpoint start first = endpoint start second →
          walkWeight weight first = walkWeight weight second
      let stepFormula (weight : Step → ℝ) (α : Fin d → ℝ) (β : ℝ) : Prop :=
        ∀ step : Step, weight step = β * Finset.prod Finset.univ (fun i => α i ^ step.val i)
      ∀ (weight : Step → ℝ),
        (∀ step, 0 < weight step) →
        ∀ (α : Fin d → ℝ) (β : ℝ), scalesSeries weight α β →
          central weight ∧ stepFormula weight α β
