import LeanVerify.Invariants
namespace LeanVerify
theorem mend_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mendMint st amt val = none := by
  simp [mendMint, hLock]

theorem mend_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mendUnitCostWei) : mendMint st amt val = none := by
  unfold mendMint
  simp [Nat.not_le_of_lt hUnder]

theorem mend_zero_owner_rejected (st : ContractState) :
    mendAcceptOwner st 0 = none := by
  simp [mendAcceptOwner]
end LeanVerify
