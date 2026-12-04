import LeanVerify.Correctness
namespace LeanVerify
def balladInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (balladMint balladInit 2 (2 * balladUnitCostWei)).isSome = true := by decide
example : balladMint { balladInit with locked := 2 } 1 balladUnitCostWei = none := by decide
example : balladAcceptOwner balladInit 0 = none := by decide
end LeanVerify
