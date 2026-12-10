import RHLibs.Analytic.PrimeNumberTheorem
import RHLibs.PadicHodge.PeriodRings
import RHLibs.PadicHodge.Kisin
import RHLibs.Shimura.ComplexTheta
import RHLibs.SiegelWeil.AdelicBase
import RHLibs.GLn.SchurModule
import RHLibs.ClassField.GaloisCohomology
import RHLibs.DiscreteSeries.Haar

-- Module #1: Prime Number Theorem in APs
#print axioms RHLibs.Analytic.entireL_ne_zero
#print axioms RHLibs.Analytic.LSeriesHasSum_mul_vonMangoldt
#print axioms RHLibs.Analytic.norm_regularL_le_sq
#print axioms RHLibs.Analytic.eventually_norm_logDeriv_entireL_le
#print axioms RHLibs.Analytic.eventually_abs_le_inv_pow_of_transform

-- Module #2: p-adic Hodge Period Rings
#print axioms New.Period.ax_mem_closure_fixedField
#print axioms New.Period.Ainf.isAdicComplete_span_pair
#print axioms New.Period.exists_Ainf_eq_of_contraction
#print axioms New.Period.Bmax.fundamental_sequence_surjective

-- Module #3: Kisin Charts & Bicommutant
#print axioms New.Lift.Chart.dvd_of_dvd_E_pow_mul
#print axioms New.Lift.Chart.z_dvd_of_dvd_E_pow_mul

-- Module #4: Shimura Complex Theta & Frobenius Dimension Formula
#print axioms New.ThetaTori.isAppellHumbert_canonicalMultiplier
#print axioms New.IsAppellHumbert.normalizedShift_normalizedShift

-- Module #5: Siegel-Weil Adelic Base & Principal Ideles
#print axioms New.integrable_prod_inv_one_add_log_sq

-- Module #6: GL(n) Schur Modules
#print axioms New.continuous_schur

-- Module #7: Galois Cohomology & Tate Index Formula
#print axioms New.Tate.index_formula

-- Module #8: Discrete Series Haar Measure & Gram Polar Coordinates
#print axioms New.IsGramSection.lintegral_eq
