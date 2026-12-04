import LeanVerify.Invariants
namespace LeanVerify
theorem depingate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : depingateMint st amt val = none := by
  simp [depingateMint, hLock]

theorem depingate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * depingateUnitCostWei) : depingateMint st amt val = none := by
  unfold depingateMint
  simp [Nat.not_le_of_lt hUnder]

theorem depingate_zero_owner_rejected (st : ContractState) :
    depingateAcceptOwner st 0 = none := by
  simp [depingateAcceptOwner]
end LeanVerify
