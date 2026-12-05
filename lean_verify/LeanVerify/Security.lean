import LeanVerify.Invariants
namespace LeanVerify
theorem multirisk_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multirisk_kitMint st amt val = none := by
  simp [multirisk_kitMint, hLock]

theorem multirisk_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multirisk_kitUnitCostWei) : multirisk_kitMint st amt val = none := by
  unfold multirisk_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem multirisk_kit_zero_owner_rejected (st : ContractState) :
    multirisk_kitAcceptOwner st 0 = none := by
  simp [multirisk_kitAcceptOwner]
end LeanVerify
