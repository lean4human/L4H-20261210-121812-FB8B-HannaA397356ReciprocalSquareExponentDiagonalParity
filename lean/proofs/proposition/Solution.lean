-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.ReciprocalSquareExponentDiagonalParity

open PowerSeries
open D5.S1.Recurrence.Residue.ReciprocalSquareExponentDiagonalParity
  (a generating_unique hanna_conjecture_a397356)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro A R hInv hA0 hA1 hDiag n
  have hA0' : constantCoeff A = 1 := by
    simpa only [coeff_zero_eq_constantCoeff] using hA0
  have hR0' : constantCoeff R = 1 := by
    have h := congrArg (fun P : PowerSeries ℤ => constantCoeff P) hInv
    simpa only [map_mul, hA0', mul_one, map_one] using h
  have hR0 : coeff 0 R = 1 := by
    simpa only [coeff_zero_eq_constantCoeff] using hR0'
  have hR1 : coeff 1 R = -1 := by
    have h := congrArg (coeff 1) hInv
    rw [coeff_one_mul, hR0', hA0', hA1] at h
    simp only [coeff_one, one_ne_zero, if_false, mul_one, one_mul] at h
    omega
  have hA := (generating_unique R A hR0 hR1 hDiag hInv).2
  rw [hA]
  simpa only [a] using hanna_conjecture_a397356 n
