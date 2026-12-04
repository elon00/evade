import LeanVerify.Correctness
namespace LeanVerify
def evadeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evadeMint evadeInit 2 (2 * evadeUnitCostWei)).isSome = true := by decide
example : evadeMint { evadeInit with locked := 2 } 1 evadeUnitCostWei = none := by decide
example : evadeAcceptOwner evadeInit 0 = none := by decide
end LeanVerify
