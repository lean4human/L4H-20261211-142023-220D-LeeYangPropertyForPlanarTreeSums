import Mathlib

open scoped BigOperators
open Finset Polynomial SimpleGraph

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (m : ℕ), 1 ≤ m →
    ∀ (n : Fin m → ℕ), (∀ i, 2 ≤ n i) →
    let trees : Finset ((Fin m → Fin (m + 1)) × (Fin m → Fin (m + 1))) :=
      Finset.univ.filter fun endpoints =>
        (∀ i, endpoints.1 i ≠ endpoints.2 i) ∧
        Function.Injective (fun i => s(endpoints.1 i, endpoints.2 i)) ∧
        (SimpleGraph.fromEdgeSet
          (Set.range fun i => s(endpoints.1 i, endpoints.2 i))).IsTree
    let splits : Finset (Fin m → ℕ) :=
      Fintype.piFinset (fun i => Finset.Icc 1 (n i - 1))
    let partFactor (a : ℕ) : ℂ :=
      (Nat.factorial (2 * a) : ℂ) /
        ((Nat.factorial (a - 1) : ℂ) * (Nat.factorial a : ℂ))
    let ensemble : Polynomial ℂ :=
      ∑ endpoints ∈ trees, ∑ k ∈ splits,
        let outgoing (v : Fin (m + 1)) := Finset.univ.filter (fun i => endpoints.1 i = v)
        let incoming (v : Fin (m + 1)) := Finset.univ.filter (fun i => endpoints.2 i = v)
        let degree (v : Fin (m + 1)) := (outgoing v).card + (incoming v).card
        let mass (v : Fin (m + 1)) :=
          (∑ i ∈ outgoing v, (n i - k i)) + (∑ i ∈ incoming v, k i)
        let vertexFactor (v : Fin (m + 1)) : ℂ :=
          ((Nat.factorial (mass v - 1) : ℂ) /
            (Nat.factorial (mass v - degree v + 2) : ℂ)) *
          (∏ i ∈ outgoing v, partFactor (n i - k i)) *
          (∏ i ∈ incoming v, partFactor (k i))
        C (∏ i : Fin m, (Nat.choose (2 * n i) (2 * k i) : ℂ)) *
          (∏ v : Fin (m + 1),
            C (vertexFactor v) * (1 + C ((-1 : ℂ) ^ degree v) * X ^ mass v))
    ∀ z : ℂ, ensemble.IsRoot z → ‖z‖ = 1
