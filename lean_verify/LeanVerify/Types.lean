-- Grounded in mend (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mendUnitCostWei : Nat := 1
def mendMaxCap : Nat := 10000
def mendDecimals : Nat := 9
inductive MendErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
