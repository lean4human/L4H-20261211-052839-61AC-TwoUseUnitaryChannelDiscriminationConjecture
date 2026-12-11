import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ), 0 < d → 0 < n →
    let Slot : Type := Fin d × Fin d
    let Joint : Type := Slot × Slot
    letI : Fintype Slot := inferInstanceAs (Fintype (Fin d × Fin d))
    letI : Fintype Joint := inferInstanceAs (Fintype (Slot × Slot))
    let identityEntry (row column : Fin d) : ℂ := if row = column then 1 else 0
    let positive {ι : Type} [Fintype ι] (operator : Matrix ι ι ℂ) : Prop :=
      (∀ row column, operator row column = star (operator column row)) ∧
        ∀ vector : ι → ℂ,
          0 ≤ (Finset.univ.sum fun row => Finset.univ.sum fun column =>
            star (vector row) * operator row column * vector column).re
    let isChannel (choi : Matrix Slot Slot ℂ) : Prop :=
      positive choi ∧
        ∀ row column : Fin d,
          (Finset.univ.sum fun output : Fin d => choi (row, output) (column, output)) =
            identityEntry row column
    let isUnitary (operator : Matrix (Fin d) (Fin d) ℂ) : Prop :=
      ∀ row column : Fin d,
        (Finset.univ.sum fun input : Fin d => operator row input * star (operator column input)) =
          identityEntry row column
    let unitaryChoi (operator : Matrix (Fin d) (Fin d) ℂ) : Matrix Slot Slot ℂ :=
      fun row column => operator row.2 row.1 * star (operator column.2 column.1)
    let tensor (first second : Matrix Slot Slot ℂ) : Matrix Joint Joint ℂ :=
      fun row column => first row.1 column.1 * second row.2 column.2
    let traceProduct (left right : Matrix Joint Joint ℂ) : ℂ :=
      Finset.univ.sum fun row => Finset.univ.sum fun column => left row column * right column row
    let total (tester : Fin n → Matrix Joint Joint ℂ) : Matrix Joint Joint ℂ :=
      fun row column => Finset.univ.sum fun label => tester label row column
    let general (tester : Fin n → Matrix Joint Joint ℂ) : Prop :=
      (∀ label, positive (tester label)) ∧
        ∀ first second : Matrix Slot Slot ℂ,
          isChannel first → isChannel second → traceProduct (total tester) (tensor first second) = 1
    let sequential (tester : Fin n → Matrix Joint Joint ℂ) : Prop :=
      (∀ label, positive (tester label)) ∧
        ∃ (reduced : Matrix (Slot × Fin d) (Slot × Fin d) ℂ)
          (state : Matrix (Fin d) (Fin d) ℂ),
          (∀ row column : Joint,
            total tester row column = reduced (row.1, row.2.1) (column.1, column.2.1) *
              identityEntry row.2.2 column.2.2) ∧
          (∀ row column : Slot,
            (Finset.univ.sum fun input : Fin d => reduced (row, input) (column, input)) =
              state row.1 column.1 * identityEntry row.2 column.2) ∧
          (Finset.univ.sum fun input : Fin d => state input input) = 1
    let score (prior : Fin n → ℝ) (operators : Fin n → Matrix (Fin d) (Fin d) ℂ)
        (tester : Fin n → Matrix Joint Joint ℂ) : ℝ :=
      Finset.univ.sum fun label =>
        let choi := unitaryChoi (operators label)
        prior label * (traceProduct (tester label) (tensor choi choi)).re
    ∀ (prior : Fin n → ℝ) (operators : Fin n → Matrix (Fin d) (Fin d) ℂ),
      (∀ label, 0 ≤ prior label) → Finset.univ.sum prior = 1 →
      (∀ label, isUnitary (operators label)) →
      ∀ generalTester : Fin n → Matrix Joint Joint ℂ,
        general generalTester →
        ∃ sequentialTester : Fin n → Matrix Joint Joint ℂ,
          sequential sequentialTester ∧ score prior operators generalTester ≤ score prior operators sequentialTester
