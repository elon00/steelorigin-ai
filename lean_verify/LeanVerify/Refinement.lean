import LeanVerify.Correctness
namespace LeanVerify
def steelorigin_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (steelorigin_aiExecute steelorigin_aiInitNode 101 5 true).isSome = true := by decide
example : steelorigin_aiExecute steelorigin_aiInitNode 101 5 false = none := by decide
example : steelorigin_aiExecute { steelorigin_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
