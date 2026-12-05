import LeanVerify.Correctness
namespace LeanVerify
def yieldrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yieldrMint yieldrInit 2 (2 * yieldrUnitCostWei)).isSome = true := by decide
example : yieldrMint { yieldrInit with locked := 2 } 1 yieldrUnitCostWei = none := by decide
example : yieldrAcceptOwner yieldrInit 0 = none := by decide
end LeanVerify
