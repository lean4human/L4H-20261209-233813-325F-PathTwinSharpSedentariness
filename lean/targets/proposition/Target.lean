import Mathlib

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- The ordinary adjacency matrix of the path on vertices 1 through n
with an added vertex n+1 adjacent only to vertex 2. Lean indices start at zero. -/
def MonterdePathTwin.pathTwin (n : ℕ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  fun i j =>
    if (i.val + 1 = j.val ∧ j.val < n) ∨ (j.val + 1 = i.val ∧ i.val < n) ∨
        (i.val = 1 ∧ j.val = n) ∨ (i.val = n ∧ j.val = 1) then 1 else 0

/-- The adjacency quantum walk exp(itA), written using the operator norm
and the equivalent time-reversed generator -iA. -/
noncomputable def MonterdePathTwin.walk {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) (t : ℝ) : Matrix ι ι ℂ := by
  letI : NormedAddCommGroup (Matrix ι ι ℂ) := Matrix.instL2OpNormedAddCommGroup
  letI : NormedSpace ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedSpace
  letI : NormedRing (Matrix ι ι ℂ) := Matrix.instL2OpNormedRing
  letI : NormedAlgebra ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedAlgebra
  exact NormedSpace.exp ((-t) • ((-Complex.I) • A))

/-- Sharp C-sedentariness means that the positive-time infimum is C. -/
def MonterdePathTwin.sharplySedentary {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) (u : ι) (C : ℝ) : Prop :=
  0 < C ∧ C ≤ 1 ∧ sInf ((fun t : ℝ => ‖MonterdePathTwin.walk A t u u‖) '' Set.Ioi 0) = C

/-- Monterde, Example 18, arXiv:2401.00362v1, p. 7. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, Odd n → 5 ≤ n → MonterdePathTwin.sharplySedentary (MonterdePathTwin.pathTwin n) 0 (1 / n)
