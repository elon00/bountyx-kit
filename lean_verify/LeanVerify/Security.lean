import LeanVerify.Invariants
namespace LeanVerify
theorem bountyx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bountyx_kitMint st amt val = none := by
  simp [bountyx_kitMint, hLock]

theorem bountyx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bountyx_kitUnitCostWei) : bountyx_kitMint st amt val = none := by
  unfold bountyx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem bountyx_kit_zero_owner_rejected (st : ContractState) :
    bountyx_kitAcceptOwner st 0 = none := by
  simp [bountyx_kitAcceptOwner]
end LeanVerify
