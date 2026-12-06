import LeanVerify.Correctness
namespace LeanVerify
def sensorx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sensorx_gateMint sensorx_gateInit 2 (2 * sensorx_gateUnitCostWei)).isSome = true := by decide
example : sensorx_gateMint { sensorx_gateInit with locked := 2 } 1 sensorx_gateUnitCostWei = none := by decide
example : sensorx_gateAcceptOwner sensorx_gateInit 0 = none := by decide
end LeanVerify
