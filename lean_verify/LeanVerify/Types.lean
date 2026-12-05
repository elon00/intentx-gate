-- Grounded in intentx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def intentx_gateUnitCostWei : Nat := 100000
def intentx_gateMaxCap : Nat := 10000
def intentx_gateDecimals : Nat := 18
inductive IntentxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
