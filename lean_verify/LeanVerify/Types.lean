-- Grounded in namex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def namex_runUnitCostWei : Nat := 100000
def namex_runMaxCap : Nat := 10000
def namex_runDecimals : Nat := 18
inductive NamexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
