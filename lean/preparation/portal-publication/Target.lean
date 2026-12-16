import Mathlib

/-- Erdős's finite-family question for a common subgraph of chromatic cardinal ℵ₀. -/
def wishpool_target_prop : Prop :=
  let chromaticCardinal : {V : Type} → SimpleGraph V → Cardinal.{0} :=
    fun {_} G => sInf {c : Cardinal.{0} | Nonempty (G.Coloring c.out)}
  ∀ (n : ℕ) (V : Fin n → Type) (G : ∀ i, SimpleGraph (V i)),
    (∀ i, chromaticCardinal (G i) = Cardinal.aleph 1) →
      ∃ (W : Type) (H : SimpleGraph W),
        chromaticCardinal H = Cardinal.aleph0 ∧
          ∀ i, SimpleGraph.IsContained H (G i)
