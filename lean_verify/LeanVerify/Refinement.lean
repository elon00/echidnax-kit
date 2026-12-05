import LeanVerify.Correctness
namespace LeanVerify
def echidnax_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (echidnax_kitMint echidnax_kitInit 2 (2 * echidnax_kitUnitCostWei)).isSome = true := by decide
example : echidnax_kitMint { echidnax_kitInit with locked := 2 } 1 echidnax_kitUnitCostWei = none := by decide
example : echidnax_kitAcceptOwner echidnax_kitInit 0 = none := by decide
end LeanVerify
