import LeanVerify.Invariants
namespace LeanVerify
theorem spokex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spokex_kitMint st amt val = none := by
  simp [spokex_kitMint, hLock]

theorem spokex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spokex_kitUnitCostWei) : spokex_kitMint st amt val = none := by
  unfold spokex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem spokex_kit_zero_owner_rejected (st : ContractState) :
    spokex_kitAcceptOwner st 0 = none := by
  simp [spokex_kitAcceptOwner]
end LeanVerify
