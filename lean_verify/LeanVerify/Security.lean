import LeanVerify.Invariants
namespace LeanVerify
theorem echidnax_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : echidnax_kitMint st amt val = none := by
  simp [echidnax_kitMint, hLock]

theorem echidnax_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * echidnax_kitUnitCostWei) : echidnax_kitMint st amt val = none := by
  unfold echidnax_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem echidnax_kit_zero_owner_rejected (st : ContractState) :
    echidnax_kitAcceptOwner st 0 = none := by
  simp [echidnax_kitAcceptOwner]
end LeanVerify
