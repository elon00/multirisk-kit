import LeanVerify.Correctness
namespace LeanVerify
def multirisk_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multirisk_kitMint multirisk_kitInit 2 (2 * multirisk_kitUnitCostWei)).isSome = true := by decide
example : multirisk_kitMint { multirisk_kitInit with locked := 2 } 1 multirisk_kitUnitCostWei = none := by decide
example : multirisk_kitAcceptOwner multirisk_kitInit 0 = none := by decide
end LeanVerify
