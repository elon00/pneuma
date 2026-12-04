import LeanVerify.Invariants
namespace LeanVerify
theorem pneuma_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pneumaMint st amt val = none := by
  simp [pneumaMint, hLock]

theorem pneuma_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pneumaUnitCostWei) : pneumaMint st amt val = none := by
  unfold pneumaMint
  simp [Nat.not_le_of_lt hUnder]

theorem pneuma_zero_owner_rejected (st : ContractState) :
    pneumaAcceptOwner st 0 = none := by
  simp [pneumaAcceptOwner]
end LeanVerify
