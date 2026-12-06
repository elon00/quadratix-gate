-- Grounded in quadratix-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quadratix_gateUnitCostWei : Nat := 100000
def quadratix_gateMaxCap : Nat := 10000
def quadratix_gateDecimals : Nat := 18
inductive QuadratixGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
