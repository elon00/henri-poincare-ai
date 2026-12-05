import LeanVerify.Correctness
namespace LeanVerify
def henri_poincare_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (henri_poincare_aiDisburse henri_poincare_aiInitReserve 7 200).isSome = true := by decide
example : henri_poincare_aiDisburse henri_poincare_aiInitReserve 9 200 = none := by decide
example : henri_poincare_aiDisburse henri_poincare_aiInitReserve 7 600 = none := by decide
end LeanVerify
