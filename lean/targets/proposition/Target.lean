import Mathlib

def wishpool_target_prop : Prop :=
  let innerProduct (basisA basisB : Fin 6 → Fin 6 → ℂ) (i j : Fin 6) : ℂ :=
    Finset.univ.sum (fun r : Fin 6 => star (basisA r i) * basisB r j)
  let normalizedHadamard (basis : Fin 6 → Fin 6 → ℂ) : Prop :=
    (∀ i j : Fin 6, innerProduct basis basis i j = (if i = j then (1 : ℂ) else 0)) ∧
    (∀ i j : Fin 6, Complex.normSq (basis i j) = (1 : ℝ) / 6)
  let mutuallyUnbiased (basisA basisB : Fin 6 → Fin 6 → ℂ) : Prop :=
    ∀ i j : Fin 6, Complex.normSq (innerProduct basisA basisB i j) = (1 : ℝ) / 6
  let isPhase (z : ℂ) : Prop := Complex.normSq z = 1
  let szollosi (x y u v : ℂ) : Fin 6 → Fin 6 → ℂ :=
    ![![1, 1, 1, 1, 1, 1],
      ![1, x ^ 2 * y, x * y ^ 2, x * y / (u * v), u * x * y, v * x * y],
      ![1, x / y, x ^ 2 * y, x / u, x / v, u * v * x],
      ![1, u * v * x, u * x * y, -1, -(u * x * y), -(u * v * x)],
      ![1, x / u, v * x * y, -(x / u), -1, -(v * x * y)],
      ![1, x / v, x * y / (u * v), -(x * y / (u * v)), -(x / v), -1]]
  ∀ x y u v : ℂ,
    isPhase x → isPhase y → isPhase u → isPhase v →
    x + y + (x * y)⁻¹ + u + v + (u * v)⁻¹ = 0 →
    let h : Fin 6 → Fin 6 → ℂ :=
      fun i j => szollosi x y u v i j / ((Real.sqrt 6 : ℝ) : ℂ)
    normalizedHadamard h →
    ¬ ∃ k l : Fin 6 → Fin 6 → ℂ,
      normalizedHadamard k ∧ normalizedHadamard l ∧
      mutuallyUnbiased h k ∧ mutuallyUnbiased h l ∧ mutuallyUnbiased k l
