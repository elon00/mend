import LeanVerify.Correctness
namespace LeanVerify
def mendInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mendMint mendInit 2 (2 * mendUnitCostWei)).isSome = true := by decide
example : mendMint { mendInit with locked := 2 } 1 mendUnitCostWei = none := by decide
example : mendAcceptOwner mendInit 0 = none := by decide
end LeanVerify
