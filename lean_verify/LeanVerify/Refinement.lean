import LeanVerify.Correctness
namespace LeanVerify
def markxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (markxMint markxInit 2 (2 * markxUnitCostWei)).isSome = true := by decide
example : markxMint { markxInit with locked := 2 } 1 markxUnitCostWei = none := by decide
example : markxAcceptOwner markxInit 0 = none := by decide
end LeanVerify
