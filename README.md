# RHLibs — Standalone Reusable Modules Extracted from `leanprover-community/riemann-hypothesis`

This package extracts, decouples, and verifies standalone Lean 4 mathematical libraries from `leanprover-community/riemann-hypothesis` (`src/Lib/`) for reuse in other formalization projects and for upstreaming to **TauCeti** and **Mathlib 4**.

All modules below compile with **zero errors, zero `sorry`**, and depend strictly on Lean's 3 standard axioms (`[propext, Classical.choice, Quot.sound]`), verified by [`VerifyAll.lean`](VerifyAll.lean).

## Included Verified Modules (5 Pillars, 30+ Lean Files)

1. **Prime Number Theorem in Arithmetic Progressions** (`RHLibs.Analytic.PrimeNumberTheorem`)
   - `EntireLFunction.lean`, `LFunctionGrowth.lean` (Hadamard 3-lines bound), `ZeroFreeRegion.lean` (3-4-1 zero-free region & `logDeriv` bound), `Tauberian.lean` (power-of-log Tauberian theorem via Gamma density & Cauchy estimates).
   - Ready for direct PR to `TauCetiProject/TauCeti` — see [`PR_DRAFT_TAUCETI_PNT.md`](PR_DRAFT_TAUCETI_PNT.md).
2. **$p$-adic Hodge Period Rings & Profinite Galois Cocycles** (`RHLibs.PadicHodge.PeriodRings`)
   - `AxTheorem.lean`, `Ainf.lean` ($(p,\xi)$-adic completeness of $A_{\mathrm{inf}}$), `CrystallineRings.lean` ($A_{\max}, B^+, B_{\max}$), `DeRhamPeriods.lean` ($B_{\mathrm{dR}}$ and Fontaine's fundamental exact sequence), plus `ContinuousCocycles.lean` and `ClassField/Places/*`.
3. **Kisin Charts & Bicommutant** (`RHLibs.PadicHodge.Kisin`)
   - `Charts.lean` and `Bicommutant.lean` ($S$-subalgebra $S_B$ of $B^+$ and divisibility criteria along $E$ and $z$).
4. **Shimura Complex Theta & Frobenius Dimension Formula** (`RHLibs.Shimura.ComplexTheta`)
   - `AppellHumbertData.lean` and `DimensionFormula.lean` (basis-free Frobenius dimension formula and canonical theta multipliers on complex tori).
5. **Siegel–Weil Adelic Foundation** (`RHLibs.SiegelWeil.AdelicBase`)
   - `Adeles/Basic.lean`, `Adeles/AdditiveCharacter.lean`, `QuotientMeasure/Basic.lean`, `CongruenceSubgroups.lean`, `IdempotentKernel.lean`, and `SiegelWeil/Tower/PrincipalIdeles.lean`.

## Verification

```bash
lake build
lake env lean VerifyAll.lean
```

## Attribution & License

Derived from `leanprover-community/riemann-hypothesis` (Apache 2.0, commit `b658792497a`), originally authored by Levent Alpöge with Claude and refined by Luke Sernau and the Lean community. See [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).
