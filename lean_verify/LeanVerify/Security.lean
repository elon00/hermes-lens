import LeanVerify.Invariants
namespace LeanVerify
theorem hermes_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hermes_lensMint st amt val = none := by
  simp [hermes_lensMint, hLock]

theorem hermes_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hermes_lensUnitCostWei) : hermes_lensMint st amt val = none := by
  unfold hermes_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem hermes_lens_zero_owner_rejected (st : ContractState) :
    hermes_lensAcceptOwner st 0 = none := by
  simp [hermes_lensAcceptOwner]
end LeanVerify
