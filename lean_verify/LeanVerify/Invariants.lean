import LeanVerify.Transitions
namespace LeanVerify
def henri_poincare_aiCurvePrice (supply : Nat) : Nat :=
  henri_poincare_aiInitialPrice + henri_poincare_aiSlope * supply
end LeanVerify
