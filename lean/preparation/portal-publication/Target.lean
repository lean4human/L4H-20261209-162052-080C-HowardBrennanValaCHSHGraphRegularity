import Mathlib

open scoped BigOperators Matrix Kronecker

/-- The positive primitive phase for the standard cyclic basis. -/
noncomputable def CHSH.phase (p : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / p)

/-- The generalized Pauli shift, sending the basis vector at y to the one at y + 1. -/
def CHSH.shift (p : ℕ) [NeZero p] : Matrix (ZMod p) (ZMod p) ℂ :=
  Matrix.circulant (fun i => if i = 1 then 1 else 0)

/-- The generalized Pauli phase operator. -/
noncomputable def CHSH.clock (p : ℕ) : Matrix (ZMod p) (ZMod p) ℂ :=
  Matrix.diagonal (fun i => CHSH.phase p ^ i.val)

/-- Alice's setting from equations (66) and (67) of arXiv:1501.04342v1. -/
noncomputable def CHSH.aliceOp (p : ℕ) [Fact p.Prime] (j : ZMod p) :
    Matrix (ZMod p) (ZMod p) ℂ :=
  if p = 2 then
    if j = 0 then CHSH.shift p else Complex.I • (CHSH.shift p * CHSH.clock p)
  else
    CHSH.phase p ^ (j * (j + 1)).val • (CHSH.shift p * CHSH.clock p ^ j.val)

/-- Bob's setting from equations (66) and (67) of arXiv:1501.04342v1. -/
noncomputable def CHSH.bobOp (p : ℕ) [Fact p.Prime] (k : ZMod p) :
    Matrix (ZMod p) (ZMod p) ℂ :=
  if p = 2 then
    if k = 0 then CHSH.shift p else Complex.I • (CHSH.shift p * CHSH.clock p)
  else
    let h : ZMod p := (2 : ZMod p)⁻¹
    CHSH.phase p ^ (h ^ 2 * (k ^ 2 + 2 * k)).val •
      (CHSH.shift p * CHSH.clock p ^ (h * k).val)

/-- The normalized spectral projector at the phase labelled by a. -/
noncomputable def CHSH.eigenProj (p : ℕ) [Fact p.Prime]
    (M : Matrix (ZMod p) (ZMod p) ℂ) (a : ZMod p) : Matrix (ZMod p) (ZMod p) ℂ :=
  (p : ℂ)⁻¹ • ∑ m : Fin p,
    CHSH.phase p ^ (-(m : ZMod p) * a).val • M ^ m.val

/-- The product projector with Alice's outcome a and Bob's outcome -j*k-a. -/
noncomputable def CHSH.vertexProj (p : ℕ) [Fact p.Prime] (v : ZMod p × ZMod p × ZMod p) :
    Matrix (ZMod p × ZMod p) (ZMod p × ZMod p) ℂ :=
  CHSH.eigenProj p (CHSH.aliceOp p v.1) v.2.2 ⊗ₖ
    CHSH.eigenProj p (CHSH.bobOp p v.2.1) (-v.1 * v.2.1 - v.2.2)

/-- The projector graph has p³ distinct vertices and the degree in equation (72). -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ (p : ℕ), ∀ [Fact p.Prime],
    Function.Injective (CHSH.vertexProj p) ∧
      (∀ v, Matrix.trace (CHSH.vertexProj p v) = 1 ∧
        CHSH.vertexProj p v * CHSH.vertexProj p v = CHSH.vertexProj p v) ∧
      ∀ v,
        (Finset.univ.filter
          (fun w => w ≠ v ∧ CHSH.vertexProj p v * CHSH.vertexProj p w = 0)).card =
          (2 * p - 1) * (p - 1)
