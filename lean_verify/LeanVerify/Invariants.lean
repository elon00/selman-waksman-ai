import LeanVerify.Transitions
namespace LeanVerify
def selman_waksman_aiCurvePrice (supply : Nat) : Nat :=
  selman_waksman_aiInitialPrice + selman_waksman_aiSlope * supply
end LeanVerify
