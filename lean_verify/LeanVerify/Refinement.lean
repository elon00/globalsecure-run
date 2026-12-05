import LeanVerify.Correctness
namespace LeanVerify
def globalsecure_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (globalsecure_runMint globalsecure_runInit 2 (2 * globalsecure_runUnitCostWei)).isSome = true := by decide
example : globalsecure_runMint { globalsecure_runInit with locked := 2 } 1 globalsecure_runUnitCostWei = none := by decide
example : globalsecure_runAcceptOwner globalsecure_runInit 0 = none := by decide
end LeanVerify
