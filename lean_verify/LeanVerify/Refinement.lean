import LeanVerify.Correctness
namespace LeanVerify
def lawxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lawxMint lawxInit 2 (2 * lawxUnitCostWei)).isSome = true := by decide
example : lawxMint { lawxInit with locked := 2 } 1 lawxUnitCostWei = none := by decide
example : lawxAcceptOwner lawxInit 0 = none := by decide
end LeanVerify
