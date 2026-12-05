import LeanVerify.Invariants
namespace LeanVerify
theorem yieldr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yieldrMint st amt val = none := by
  simp [yieldrMint, hLock]

theorem yieldr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yieldrUnitCostWei) : yieldrMint st amt val = none := by
  unfold yieldrMint
  simp [Nat.not_le_of_lt hUnder]

theorem yieldr_zero_owner_rejected (st : ContractState) :
    yieldrAcceptOwner st 0 = none := by
  simp [yieldrAcceptOwner]
end LeanVerify
