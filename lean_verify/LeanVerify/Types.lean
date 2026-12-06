-- Grounded in sensorx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sensorx_gateUnitCostWei : Nat := 100000
def sensorx_gateMaxCap : Nat := 10000
def sensorx_gateDecimals : Nat := 18
inductive SensorxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
