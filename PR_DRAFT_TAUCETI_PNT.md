# PR Taslağı: `TauCetiProject/TauCeti` (ve `mathlib4` Upstream Yolu)

> **Önerilen Hedef Depo:** `TauCetiProject/TauCeti` (çünkü 4 dosya `Mathlib` + `TauCeti` üzerine kurulu ve `TauCeti`, `riemann-hypothesis` modüllerinin `mathlib4`'e taşınmadan önceki resmi topluluk kütüphanesidir).
> **Alternatif:** Bağımsız GitHub reposu (`rh-math-libs`) olarak yayımlayıp diğer Lean 4 projelerinde `[[require]]` ile doğrudan kullanılabilir.

---

## PR Başlığı (Title)

```text
feat(NumberTheory): add Dirichlet L-function growth, 3-4-1 zero-free region, and power-of-log Tauberian theorem
```

---

## PR Açıklaması (Body — Kopyala-Yapıştır Hazır)

```markdown
### Summary

This PR extracts and decouples four self-contained analytic number theory modules from `leanprover-community/riemann-hypothesis` (`src/Lib/Analytic/EntireLFunction.lean` and `src/Lib/Analytic/PrimeNumberTheorem/*`), removing all project-specific dependencies (`Lib.Speed`, `Lib.General.NumberTheory.ImaginaryQuadraticField`, `Lib.Adelic`, and `New.*`):

1. **`EntireLFunction.lean`**:
   - Defines `entireL χ` (`L(s, χ)` for non-principal `χ`, and `LFunctionTrivChar₁ N` for principal `χ`).
   - Proves `entireL_ne_zero` (`Re s ≥ 1`), `LSeriesHasSum_mul_vonMangoldt`, `IsPolar` / `isPolar_of_tendsto`, and `tendsto_sub_mul_logDeriv_entireL_analyticOrderNatAt`.
2. **`PrimeNumberTheorem/LFunctionGrowth.lean`**:
   - Defines `regularL χ` (`L(s, χ)` multiplied by `(s - 1) / s` when `χ = 1`).
   - Proves the Hadamard three-lines bound `norm_regularL_le_sq`: `‖regularL χ s‖ ≤ l ^ 2` for `Re s ≥ 1 - 1 / l`, `‖s‖ ≤ 3 exp l`, `l ≥ 10¹⁰`, `N ≤ exp l` (Montgomery–Vaughan 2007, Lemma 10.15).
3. **`PrimeNumberTheorem/ZeroFreeRegion.lean`**:
   - Proves the classical 3-4-1 zero-free region and logarithmic derivative bound `eventually_norm_logDeriv_entireL_le`: for large `l`, `entireL χ s ≠ 0` and `‖logDeriv (entireL χ) s‖ ≤ 2 l ^ 25` on `Re s ≥ 1 - l ^ (-25)`, `‖s‖ ≤ exp l` (Montgomery–Vaughan 2007, Ch. 11).
4. **`PrimeNumberTheorem/Tauberian.lean`**:
   - Proves the power-of-log Tauberian theorem `eventually_abs_le_inv_pow_of_transform`: if `R` is measurable and locally Lipschitz on `[0, ∞)` and its transform `(F s - F 1) / (s - 1)` extends holomorphically with polynomial growth `l ^ A` on `Re s ≥ 1 - l ^ (-A)`, `‖s‖ ≤ exp l`, then `|R u| ≤ u ^ (-B)` eventually for every `B : ℕ` (Montgomery–Vaughan 2007, §6.2, via Gamma density & Cauchy estimates without contour integration).

### Key Refactorings Done

- Inlined `entireL` directly into `EntireLFunction.lean`, completely eliminating the transitive dependency on `ImaginaryQuadraticField` and `Adeles`.
- Removed `Lib.Speed` from `Tauberian.lean` — compiles cleanly under stock `Mathlib` + `TauCeti` settings.
- Replaced `exp_one_lt_three.le` with `Real.exp_one_lt_d9` from `Mathlib.Analysis.Complex.ExponentialBounds`.
- Verified zero `sorry`, zero linter warnings, and standard axioms only (`[propext, Classical.choice, Quot.sound]`).

### Verification

Tested on `leanprover/lean4:v4.37.0-rc1` against `mathlib` (`31ce06ea`) and `TauCeti` (`1fb0789b`):

```text
Build completed successfully (8736 jobs).
'RHLibs.Analytic.entireL_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'RHLibs.Analytic.LSeriesHasSum_mul_vonMangoldt' depends on axioms: [propext, Classical.choice, Quot.sound]
'RHLibs.Analytic.norm_regularL_le_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'RHLibs.Analytic.eventually_norm_logDeriv_entireL_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'RHLibs.Analytic.eventually_abs_le_inv_pow_of_transform' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### Attribution

Derived from `leanprover-community/riemann-hypothesis` (Apache 2.0, commit `b658792497a`), originally authored by Levent Alpöge with Claude and refined by Luke Sernau and the Lean community.
```

---

## `mathlib4`'e Doğrudan Taşıma Kontrol Listesi (İleri Aşama)

Bu 4 dosyanın `TauCeti`'ye olan yalnızca **6 küçük import** bağımlılığı vardır; bunlar `mathlib4`'e girdikten sonra 4 dosya sıfır ek bağımlılıkla `Mathlib.NumberTheory.LSeries.*` altına taşınabilir:
1. `TauCeti.Analysis.Contour.Residue.LogDeriv`
2. `TauCeti.Analysis.Contour.Residue.SimplePole`
3. `TauCeti.Analysis.LaplaceTransform.Basic`
4. `TauCeti.Analysis.Convex.Lipschitz`
5. `TauCeti.Probability.Distributions.Gamma.Lipschitz`
6. `TauCeti.NumberTheory.DirichletCharacter.LFunction.Bounds` & `LogDeriv.Basic`
