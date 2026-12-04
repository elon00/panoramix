import LeanVerify.Invariants
namespace LeanVerify
theorem panoramix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : panoramixMint st amt val = none := by
  simp [panoramixMint, hLock]

theorem panoramix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * panoramixUnitCostWei) : panoramixMint st amt val = none := by
  unfold panoramixMint
  simp [Nat.not_le_of_lt hUnder]

theorem panoramix_zero_owner_rejected (st : ContractState) :
    panoramixAcceptOwner st 0 = none := by
  simp [panoramixAcceptOwner]
end LeanVerify
