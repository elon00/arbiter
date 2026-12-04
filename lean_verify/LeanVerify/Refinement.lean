import LeanVerify.Correctness
namespace LeanVerify
def arbiterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arbiterMint arbiterInit 2 (2 * arbiterUnitCostWei)).isSome = true := by decide
example : arbiterMint { arbiterInit with locked := 2 } 1 arbiterUnitCostWei = none := by decide
example : arbiterAcceptOwner arbiterInit 0 = none := by decide
end LeanVerify
