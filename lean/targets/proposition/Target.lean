import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.SetTheory.Cardinal.Finite

def rylkoStep (w j : ℕ) (d : Fin 4) : ℕ :=
  if d.val = 0 then (j + 1) % w
  else if d.val = 1 then (j + w - 1) % w
  else if d.val = 2 then j
  else (j + 1) % w

def rylkoIncident {w : ℕ} (e : Fin w × Fin w × Fin 4) (i j : Fin w) : Prop :=
  let r := e.1.val
  let c := e.2.1.val
  let d := e.2.2
  (i.val = r ∧ j.val = c) ∨
    (i.val = (if d.val = 0 then r else (r + 1) % w) ∧ j.val = rylkoStep w c d)

def rylkoTiling (w : ℕ) (E : Finset (Fin w × Fin w × Fin 4)) : Prop :=
  ∀ i j : Fin w, ∃! e, e ∈ E ∧ rylkoIncident e i j

noncomputable def rylkoTorus (n : ℕ) : ℕ :=
  Nat.card {E : Finset (Fin (2 * n) × Fin (2 * n) × Fin 4) // rylkoTiling (2 * n) E}

def rylkoInside {w : ℕ} (e : Fin w × Fin w × Fin 4) : Prop :=
  let r := e.1.val
  let c := e.2.1.val
  let d := e.2.2.val
  (d ≠ 0 → r + 1 < w) ∧ (d = 1 → 0 < c) ∧ (d = 0 ∨ d = 3 → c + 1 < w)

noncomputable def rylkoFree (n : ℕ) : ℕ :=
  Nat.card {E : Finset (Fin (2 * n) × Fin (2 * n) × Fin 4) //
    rylkoTiling (2 * n) E ∧ ∀ e ∈ E, rylkoInside e}

open Filter
open scoped Topology

def wishpool_target_prop : Prop :=
  ∃ s : ℝ,
    Tendsto (fun n : ℕ => Real.log (rylkoFree n : ℝ) / (4 * (n : ℝ) ^ 2)) atTop (𝓝 s) ∧
    Tendsto (fun n : ℕ => (rylkoTorus n : ℝ) /
      (2 * Real.exp (4 * s * (n : ℝ) ^ 2))) atTop (𝓝 1)
