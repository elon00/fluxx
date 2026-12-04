-- Grounded in fluxx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fluxxUnitCostWei : Nat := 1
def fluxxMaxCap : Nat := 10000
def fluxxDecimals : Nat := 9
inductive FluxxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
