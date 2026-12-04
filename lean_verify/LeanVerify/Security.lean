import LeanVerify.Invariants
namespace LeanVerify
theorem evade_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evadeMint st amt val = none := by
  simp [evadeMint, hLock]

theorem evade_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evadeUnitCostWei) : evadeMint st amt val = none := by
  unfold evadeMint
  simp [Nat.not_le_of_lt hUnder]

theorem evade_zero_owner_rejected (st : ContractState) :
    evadeAcceptOwner st 0 = none := by
  simp [evadeAcceptOwner]
end LeanVerify
