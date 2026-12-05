import LeanVerify.Invariants
namespace LeanVerify
theorem namex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : namex_runMint st amt val = none := by
  simp [namex_runMint, hLock]

theorem namex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * namex_runUnitCostWei) : namex_runMint st amt val = none := by
  unfold namex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem namex_run_zero_owner_rejected (st : ContractState) :
    namex_runAcceptOwner st 0 = none := by
  simp [namex_runAcceptOwner]
end LeanVerify
