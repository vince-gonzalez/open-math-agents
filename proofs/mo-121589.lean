import OMAStatements.S_mo_121589
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_121589.main := by
  intro m τ
  have hsplit : (2 * (Real.pi : ℂ) * Complex.I * m * (τ + 1))
      = (2 * (Real.pi : ℂ) * Complex.I * m * τ) + (m * (2 * (Real.pi : ℂ) * Complex.I)) := by
    ring
  simp only [hsplit, Complex.exp_add, Complex.exp_nat_mul_two_pi_mul_I, mul_one]
