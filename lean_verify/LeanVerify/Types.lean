-- Grounded in yieldr (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yieldrUnitCostWei : Nat := 100000
def yieldrMaxCap : Nat := 10000
def yieldrDecimals : Nat := 18
inductive YieldrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
