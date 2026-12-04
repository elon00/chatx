import LeanVerify.Correctness
namespace LeanVerify
def chatxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chatxMint chatxInit 2 (2 * chatxUnitCostWei)).isSome = true := by decide
example : chatxMint { chatxInit with locked := 2 } 1 chatxUnitCostWei = none := by decide
example : chatxAcceptOwner chatxInit 0 = none := by decide
end LeanVerify
