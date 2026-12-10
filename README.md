# RHLibs — Standalone Reusable Modules Extracted from `leanprover-community/riemann-hypothesis`

This package extracts, decouples, and prepares standalone Lean 4 libraries from `leanprover-community/riemann-hypothesis` (`src/Lib/`) for reuse in other formalization projects and for upstreaming to **TauCeti** and **Mathlib 4**.

## Pilot Module #1: Prime Number Theorem in Arithmetic Progressions (`RHLibs.Analytic`)

Completely decoupled from `Lib.Speed`, `Lib.General.NumberTheory.ImaginaryQuadraticField`, `Lib.Adelic`, and `New.*` — depends **only** on `Mathlib` and `TauCeti`:

- `RHLibs/Analytic/EntireLFunction.lean`: `entireL`, `IsPolar`, `LSeriesHasSum_mul_vonMangoldt`, residues of `logDeriv (entireL χ)`.
- `RHLibs/Analytic/PrimeNumberTheorem/LFunctionGrowth.lean`: `regularL` and Hadamard three-lines bound `‖regularL χ s‖ ≤ l²` near `Re s = 1`.
- `RHLibs/Analytic/PrimeNumberTheorem/ZeroFreeRegion.lean`: Classical 3-4-1 zero-free region `Re s ≥ 1 - l⁻²⁵`, `|s| ≤ e^l` and logarithmic derivative bound `‖logDeriv (entireL χ) s‖ ≤ 2 l²⁵`.
- `RHLibs/Analytic/PrimeNumberTheorem/Tauberian.lean`: Power-of-log Tauberian theorem (`R(v) = O(v⁻ᴮ)`) via Gamma density & Cauchy estimates.

## Module #2: $p$-adic Hodge Period Rings & Profinite Galois Cocycles (`RHLibs.PadicHodge.PeriodRings`)

Self-contained extraction (12 files, ~5.8k lines) depending **only** on `Mathlib` and `TauCeti`:

- `RHLibs/PadicHodge/PeriodRings/AxTheorem.lean`: Ax's theorem (`ax_mem_closure_fixedField`).
- `RHLibs/PadicHodge/PeriodRings/Ainf.lean`: Fontaine's period ring $A_{\mathrm{inf}}$ and $(p, \xi)$-adic completeness (`Ainf.isAdicComplete_span_pair`).
- `RHLibs/PadicHodge/PeriodRings/CrystallineRings.lean`: Crystalline period rings $A_{\max}$, $B^+$, $B_{\max}$ (`exists_Ainf_eq_of_contraction`).
- `RHLibs/PadicHodge/PeriodRings/DeRhamPeriods.lean`: $B_{\mathrm{dR}}$ and Fontaine's fundamental exact sequence (`Bmax.fundamental_sequence_surjective`).
- Plus shared foundations: `RHLibs/ClassField/GaloisCohomology/ContinuousCocycles.lean`, `RHLibs/ClassField/Places/*`, and `RHLibs/General/*`.

## Upcoming Modules (Roadmap)

3. **Kisin Modules** (`src/Lib/PadicHodge/Kisin/*`)
4. **Shimura Complex Theta & Frobenius Dimension Formula** (`src/Lib/Shimura/ComplexTheta/*`)
5. **Siegel–Weil & Rallis Inner Product Formulas** (layered extraction starting from `Lib/Adelic` + `PrincipalIdeles`)

## Attribution & License

Derived from `leanprover-community/riemann-hypothesis` (Apache 2.0), originally authored by Levent Alpöge with Claude and refined by Luke Sernau and the Lean community.
