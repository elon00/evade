-- Grounded in evade (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def evadeUnitCostWei : Nat := 1
def evadeMaxCap : Nat := 10000
def evadeDecimals : Nat := 9
inductive EvadeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
