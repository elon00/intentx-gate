import LeanVerify.Correctness
namespace LeanVerify
def intentx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (intentx_gateMint intentx_gateInit 2 (2 * intentx_gateUnitCostWei)).isSome = true := by decide
example : intentx_gateMint { intentx_gateInit with locked := 2 } 1 intentx_gateUnitCostWei = none := by decide
example : intentx_gateAcceptOwner intentx_gateInit 0 = none := by decide
end LeanVerify
