-- Grounded in panoramix (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def panoramixUnitCostWei : Nat := 100000
def panoramixMaxCap : Nat := 10000
def panoramixDecimals : Nat := 18
inductive PanoramixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
