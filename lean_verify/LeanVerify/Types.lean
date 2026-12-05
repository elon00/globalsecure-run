-- Grounded in globalsecure-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def globalsecure_runUnitCostWei : Nat := 100000
def globalsecure_runMaxCap : Nat := 10000
def globalsecure_runDecimals : Nat := 18
inductive GlobalsecureRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
