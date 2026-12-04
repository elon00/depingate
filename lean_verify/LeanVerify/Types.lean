-- Grounded in depingate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def depingateUnitCostWei : Nat := 100000
def depingateMaxCap : Nat := 10000
def depingateDecimals : Nat := 18
inductive DepingateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
