-- Grounded in ballad (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def balladUnitCostWei : Nat := 1
def balladMaxCap : Nat := 10000
def balladDecimals : Nat := 9
inductive BalladErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
