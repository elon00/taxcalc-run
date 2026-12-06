import LeanVerify.Invariants
namespace LeanVerify
theorem taxcalc_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taxcalc_runMint st amt val = none := by
  simp [taxcalc_runMint, hLock]

theorem taxcalc_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taxcalc_runUnitCostWei) : taxcalc_runMint st amt val = none := by
  unfold taxcalc_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem taxcalc_run_zero_owner_rejected (st : ContractState) :
    taxcalc_runAcceptOwner st 0 = none := by
  simp [taxcalc_runAcceptOwner]
end LeanVerify
