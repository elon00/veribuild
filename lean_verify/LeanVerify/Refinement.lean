import LeanVerify.Correctness
namespace LeanVerify
def veribuildInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veribuildMint veribuildInit 2 (2 * veribuildUnitCostWei)).isSome = true := by decide
example : veribuildMint { veribuildInit with locked := 2 } 1 veribuildUnitCostWei = none := by decide
example : veribuildAcceptOwner veribuildInit 0 = none := by decide
end LeanVerify
