-- Grounded in taxcalc-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taxcalc_runUnitCostWei : Nat := 100000
def taxcalc_runMaxCap : Nat := 10000
def taxcalc_runDecimals : Nat := 18
inductive TaxcalcRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
