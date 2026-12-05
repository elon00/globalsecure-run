import LeanVerify.Invariants
namespace LeanVerify
theorem globalsecure_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : globalsecure_runMint st amt val = none := by
  simp [globalsecure_runMint, hLock]

theorem globalsecure_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * globalsecure_runUnitCostWei) : globalsecure_runMint st amt val = none := by
  unfold globalsecure_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem globalsecure_run_zero_owner_rejected (st : ContractState) :
    globalsecure_runAcceptOwner st 0 = none := by
  simp [globalsecure_runAcceptOwner]
end LeanVerify
