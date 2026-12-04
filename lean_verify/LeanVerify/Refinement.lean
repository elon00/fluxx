import LeanVerify.Correctness
namespace LeanVerify
def fluxxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fluxxMint fluxxInit 2 (2 * fluxxUnitCostWei)).isSome = true := by decide
example : fluxxMint { fluxxInit with locked := 2 } 1 fluxxUnitCostWei = none := by decide
example : fluxxAcceptOwner fluxxInit 0 = none := by decide
end LeanVerify
