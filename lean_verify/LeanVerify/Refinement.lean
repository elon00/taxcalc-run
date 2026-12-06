import LeanVerify.Correctness
namespace LeanVerify
def taxcalc_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taxcalc_runMint taxcalc_runInit 2 (2 * taxcalc_runUnitCostWei)).isSome = true := by decide
example : taxcalc_runMint { taxcalc_runInit with locked := 2 } 1 taxcalc_runUnitCostWei = none := by decide
example : taxcalc_runAcceptOwner taxcalc_runInit 0 = none := by decide
end LeanVerify
