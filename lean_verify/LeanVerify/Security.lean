import LeanVerify.Invariants
namespace LeanVerify
theorem henri_poincare_ai_curve_price_nonzero (supply : Nat) :
    henri_poincare_aiCurvePrice supply > 0 := by
  unfold henri_poincare_aiCurvePrice henri_poincare_aiInitialPrice
  omega

theorem henri_poincare_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : henri_poincare_aiDisburse st caller amt = none := by
  simp [henri_poincare_aiDisburse, hAuth]

theorem henri_poincare_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : henri_poincare_aiDisburse st caller amt = none := by
  unfold henri_poincare_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
