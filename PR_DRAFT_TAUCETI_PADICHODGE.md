# TauCetiProject/TauCeti Upstream Audit & Non-Duplicate PR Proposal

## Live Upstream Audit (2026-12-10)

Before opening a pull request against `TauCetiProject/TauCeti`, we ran live GitHub Code Search against `TauCetiProject/TauCeti` (`main`) and verified:

| Module in `RHLibs` | Status in `TauCetiProject/TauCeti` | Recommendation |
|---|---|---|
| `Analytic/PrimeNumberTheorem` (`ZeroFreeRegion`, `Tauberian`) | **Already upstreamed** (`TauCeti/NumberTheory/DirichletCharacter/LFunction/ZeroFree.lean`, `TauCeti/Analysis/LaplaceTransform/QuantitativeTauberian.lean`) | Do **not** open duplicate PR |
| `PadicHodge/PeriodRings/Ainf` | **Already upstreamed** (`TauCeti/RingTheory/Perfectoid/Ainf.lean`) | Reuse TauCeti's `Ainf` |
| `Shimura/ComplexTheta` (`AppellHumbert`, `Frobenius`) | **Already upstreamed** (`TauCeti/Analysis/Complex/AppellHumbert/*`) | Do **not** open duplicate PR |
| **`PadicHodge/PeriodRings/AxTheorem`** (`ax_mem_closure_fixedField`) | **NOT in TauCeti** (0 matches) | **High-value upstream PR candidate!** |
| **`PadicHodge/PeriodRings/DeRhamPeriods`** (`Bmax.fundamental_sequence_surjective`) | **NOT in TauCeti** (0 matches) | **High-value upstream PR candidate!** |

## Fork & Roadmap Process

- Fork created: `https://github.com/korrayt/TauCeti`
- Per `TauCetiProject/TauCeti/README.md`, new mathematical areas are first proposed as a roadmap entry in `TauCetiProject/TauCetiRoadmap` and then implemented via PR in `TauCetiProject/TauCeti`.
- Both `AxTheorem.lean` and `DeRhamPeriods.lean` are already extracted, compiled (`0` errors, `0` sorry), and axiom-verified (`[propext, Classical.choice, Quot.sound]`) in `korrayt/rh-math-libs`.
