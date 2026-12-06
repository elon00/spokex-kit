import LeanVerify.Correctness
namespace LeanVerify
def spokex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spokex_kitMint spokex_kitInit 2 (2 * spokex_kitUnitCostWei)).isSome = true := by decide
example : spokex_kitMint { spokex_kitInit with locked := 2 } 1 spokex_kitUnitCostWei = none := by decide
example : spokex_kitAcceptOwner spokex_kitInit 0 = none := by decide
end LeanVerify
