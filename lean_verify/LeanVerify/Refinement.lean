import LeanVerify.Correctness
namespace LeanVerify
def bountyx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bountyx_kitMint bountyx_kitInit 2 (2 * bountyx_kitUnitCostWei)).isSome = true := by decide
example : bountyx_kitMint { bountyx_kitInit with locked := 2 } 1 bountyx_kitUnitCostWei = none := by decide
example : bountyx_kitAcceptOwner bountyx_kitInit 0 = none := by decide
end LeanVerify
