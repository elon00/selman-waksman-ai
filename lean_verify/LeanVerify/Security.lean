import LeanVerify.Invariants
namespace LeanVerify
theorem selman_waksman_ai_curve_price_nonzero (supply : Nat) :
    selman_waksman_aiCurvePrice supply > 0 := by
  unfold selman_waksman_aiCurvePrice selman_waksman_aiInitialPrice
  omega

theorem selman_waksman_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : selman_waksman_aiDisburse st caller amt = none := by
  simp [selman_waksman_aiDisburse, hAuth]

theorem selman_waksman_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : selman_waksman_aiDisburse st caller amt = none := by
  unfold selman_waksman_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
