import LeanVerify.Correctness
namespace LeanVerify
def selman_waksman_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (selman_waksman_aiDisburse selman_waksman_aiInitReserve 7 200).isSome = true := by decide
example : selman_waksman_aiDisburse selman_waksman_aiInitReserve 9 200 = none := by decide
example : selman_waksman_aiDisburse selman_waksman_aiInitReserve 7 600 = none := by decide
end LeanVerify
