import Mathlib

open Matrix
open scoped MatrixOrder ComplexOrder

open scoped Matrix.Norms.L2Operator in
noncomputable def HwangKimNearOrder.geometricMean {m : ℕ}
    (A B : Matrix (Fin m) (Fin m) ℂ) : Matrix (Fin m) (Fin m) ℂ :=
  CFC.rpow A (1 / 2 : ℝ) *
    CFC.rpow (CFC.rpow A (-1 / 2 : ℝ) * B * CFC.rpow A (-1 / 2 : ℝ)) (1 / 2 : ℝ) *
    CFC.rpow A (1 / 2 : ℝ)

def HwangKimNearOrder.nearOrder {m : ℕ} (A B : Matrix (Fin m) (Fin m) ℂ) : Prop :=
  (1 : Matrix (Fin m) (Fin m) ℂ) ≤ HwangKimNearOrder.geometricMean A⁻¹ B

noncomputable def HwangKimNearOrder.logEuclidean {m n : ℕ} (w : Fin n → ℝ)
    (A : Fin n → Matrix (Fin m) (Fin m) ℂ) : Matrix (Fin m) (Fin m) ℂ :=
  cfc Real.exp (∑ j : Fin n, w j • cfc Real.log (A j))

noncomputable def HwangKimNearOrder.spectralPower {m : ℕ}
    (A : Matrix (Fin m) (Fin m) ℂ) (p : ℝ) : Matrix (Fin m) (Fin m) ℂ :=
  cfc (fun t : ℝ => t ^ p) A

noncomputable def HwangKimNearOrder.buresWassersteinDistance {m : ℕ}
    (A B : Matrix (Fin m) (Fin m) ℂ) : ℝ :=
  Real.sqrt ((Matrix.trace (A + B)).re -
    2 * (Matrix.trace
      (HwangKimNearOrder.spectralPower
        (HwangKimNearOrder.spectralPower A (1 / 2) * B *
          HwangKimNearOrder.spectralPower A (1 / 2)) (1 / 2))).re)

noncomputable def HwangKimNearOrder.wassersteinBarycenter {m n : ℕ} (w : Fin n → ℝ)
    (A : Fin n → Matrix (Fin m) (Fin m) ℂ) : Matrix (Fin m) (Fin m) ℂ :=
  Classical.epsilon (fun X : Matrix (Fin m) (Fin m) ℂ =>
    X.PosDef ∧ ∀ Y : Matrix (Fin m) (Fin m) ℂ, Y.PosDef →
      (∑ j : Fin n, w j * HwangKimNearOrder.buresWassersteinDistance X (A j) ^ 2) ≤
        ∑ j : Fin n, w j * HwangKimNearOrder.buresWassersteinDistance Y (A j) ^ 2)

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ), 1 ≤ m → ∀ (n : ℕ), 2 ≤ n →
    ∀ (w : Fin n → ℝ), (∀ j : Fin n, 0 < w j) →
      (∑ j : Fin n, w j) = 1 →
    ∀ (A : Fin n → Matrix (Fin m) (Fin m) ℂ),
      (∀ j : Fin n, (A j).PosDef) →
      HwangKimNearOrder.nearOrder
        (HwangKimNearOrder.logEuclidean w A)
        (HwangKimNearOrder.wassersteinBarycenter w A)
