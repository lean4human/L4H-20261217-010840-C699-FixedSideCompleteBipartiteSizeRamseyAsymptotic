import Mathlib

private noncomputable def e560SizeRamsey (s t : ℕ) : ℕ :=
  let biclique := SimpleGraph.completeBipartiteGraph (Fin s) (Fin t)
  sInf {e : ℕ | ∃ v : ℕ, ∃ host : SimpleGraph (Fin v),
    host.edgeSet.ncard = e ∧
    ∀ red : SimpleGraph (Fin v), red ≤ host →
      biclique.IsContained red ∨ biclique.IsContained (host \ red)}

private noncomputable def e560FixedSideCoefficient (s a : ℕ) : ℝ :=
  2 * (a : ℝ) * (a.choose s : ℝ) /
    (((a / 2).choose s : ℝ) + (((a + 1) / 2).choose s : ℝ))

def wishpool_target_prop : Prop :=
  ∀ s : ℕ, 0 < s →
    ∃ c : ℝ,
      IsLeast {x : ℝ | ∃ a : ℕ, 2 * s - 2 < a ∧ x = e560FixedSideCoefficient s a} c ∧
      ∃ bound : ℝ, 0 ≤ bound ∧
        ∃ threshold : ℕ, ∀ t : ℕ, threshold ≤ t →
          |(e560SizeRamsey s t : ℝ) - c * (t : ℝ)| ≤ bound
