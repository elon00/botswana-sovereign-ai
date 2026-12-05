import LeanVerify.Correctness
namespace LeanVerify
def botswana_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (botswana_sovereign_aiExecute botswana_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : botswana_sovereign_aiExecute botswana_sovereign_aiInitNode 101 5 false = none := by decide
example : botswana_sovereign_aiExecute { botswana_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
