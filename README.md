# RHLibs — Standalone Reusable Modules Extracted from `leanprover-community/riemann-hypothesis`

This package extracts, decouples, and prepares standalone Lean 4 libraries from `leanprover-community/riemann-hypothesis` (`src/Lib/`) for reuse in other formalization projects and for upstreaming to **TauCeti** and **Mathlib 4**.

## Pilot Module #1: Prime Number Theorem in Arithmetic Progressions (`RHLibs.Analytic`)

Completely decoupled from `Lib.Speed`, `Lib.General.NumberTheory.ImaginaryQuadraticField`, `Lib.Adelic`, and `New.*` — depends **only** on `Mathlib` and `TauCeti`:

- `RHLibs/Analytic/EntireLFunction.lean`: `entireL`, `IsPolar`, `LSeriesHasSum_mul_vonMangoldt`, residues of `logDeriv (entireL χ)`.
- `RHLibs/Analytic/PrimeNumberTheorem/LFunctionGrowth.lean`: `regularL` and Hadamard three-lines bound `‖regularL χ s‖ ≤ l²` near `Re s = 1`.
- `RHLibs/Analytic/PrimeNumberTheorem/ZeroFreeRegion.lean`: Classical 3-4-1 zero-free region `Re s ≥ 1 - l⁻²⁵`, `|s| ≤ e^l` and logarithmic derivative bound `‖logDeriv (entireL χ) s‖ ≤ 2 l²⁵`.
- `RHLibs/Analytic/PrimeNumberTheorem/Tauberian.lean`: Power-of-log Tauberian theorem (`R(v) = O(v⁻ᴮ)`) via Gamma density & Cauchy estimates.

## Upcoming Modules (Roadmap)

2. **Siegel–Weil & Rallis Inner Product Formulas** (`src/Lib/SiegelWeil`, 24 files / 13.7k lines)
3. **p-adic Hodge Theory & Kisin Modules** (`src/Lib/PadicHodge`, 24 files / 15.6k lines)
4. **Artin Reciprocity / Class Field Theory** (`src/Lib/ClassField`, 47 files / 23.1k lines)
5. **Shimura Varieties** (`src/Lib/Shimura`, 43 files / 29.8k lines)

## Attribution & License

Derived from `leanprover-community/riemann-hypothesis` (Apache 2.0), originally authored by Levent Alpöge with Claude and refined by Luke Sernau and the Lean community.
