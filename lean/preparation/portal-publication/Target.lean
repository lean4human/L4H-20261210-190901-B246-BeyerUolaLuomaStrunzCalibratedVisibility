import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator
open Matrix

/-- The initial white-noise effect from Eq. (5). -/
noncomputable def CalibratedVisibility.effA
    (d : ℕ) (lam : ℝ) (a : Fin d) : Matrix (Fin d) (Fin d) ℂ :=
  (lam : ℂ) • Matrix.single a a 1 + (((1-lam)/d : ℝ) : ℂ) • 1

/-- The final white-noise effect from Eq. (5). -/
noncomputable def CalibratedVisibility.effB
    (d : ℕ) (gam : ℝ) (b : Fin d) : Matrix (Fin d) (Fin d) ℂ :=
  (gam : ℂ) • Matrix.single b b 1 + (((1-gam)/d : ℝ) : ℂ) • 1

noncomputable def CalibratedVisibility.effBU {d : ℕ} {gam : ℝ}
    (U : Matrix (Fin d) (Fin d) ℂ) (b : Fin d) :=
  star U * CalibratedVisibility.effB d gam b * U

noncomputable def CalibratedVisibility.luders
    {d : ℕ} (A rho : Matrix (Fin d) (Fin d) ℂ) :=
  CFC.sqrt A * rho * CFC.sqrt A

def CalibratedVisibility.IsPOVM {d : ℕ} {Ω : Type} [Fintype Ω]
    (M : Ω → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, (M a).PosSemidef) ∧ ∑ a, M a = 1

/-- Condition (i) for all real energy assignments. -/
def CalibratedVisibility.AverageCondition {d : ℕ}
    (W : Fin d × Fin d → Matrix (Fin d) (Fin d) ℂ)
    (A B : Fin d → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ f g : Fin d → ℝ,
    ∑ a, ∑ b, ((g b - f a : ℝ) : ℂ) • W (a,b) =
      ∑ b, (g b : ℂ) • B b - ∑ a, (f a : ℂ) • A a

/-- Condition (ii) for every diagonal input density matrix. -/
def CalibratedVisibility.FluctuationCondition {d : ℕ}
    (W : Fin d × Fin d → Matrix (Fin d) (Fin d) ℂ)
    (A B : Fin d → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ rho : Matrix (Fin d) (Fin d) ℂ, rho.PosSemidef → rho.trace = 1 →
    (∀ i j, i ≠ j → rho i j = 0) → ∀ a b,
      (W (a,b) * rho).trace = (B b * CalibratedVisibility.luders (A a) rho).trace

noncomputable def CalibratedVisibility.kappa (d : ℕ) (lam : ℝ) : ℝ :=
  2 * Real.sqrt (lam + (1-lam)/d) * Real.sqrt ((1-lam)/d) +
    ((d : ℝ)-2) * ((1-lam)/d)

noncomputable def CalibratedVisibility.visibilityBound (d : ℕ) (lam : ℝ) : ℝ :=
  2 * CalibratedVisibility.kappa d lam /
    (d + 2 * CalibratedVisibility.kappa d lam - d * CalibratedVisibility.kappa d lam)

/-- Necessity of Eq. (8) when the two conditions can be met for every unitary. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ lam gam : ℝ,
    0 < lam → lam < 1 → 0 < gam → gam < 1 →
    (∀ U ∈ Matrix.unitaryGroup (Fin d) ℂ,
      ∃ W : Fin d × Fin d → Matrix (Fin d) (Fin d) ℂ,
        CalibratedVisibility.IsPOVM W ∧
        CalibratedVisibility.AverageCondition W
          (CalibratedVisibility.effA d lam) (CalibratedVisibility.effBU (gam := gam) U) ∧
        CalibratedVisibility.FluctuationCondition W
          (CalibratedVisibility.effA d lam) (CalibratedVisibility.effBU (gam := gam) U)) →
      gam ≤ CalibratedVisibility.visibilityBound d lam
