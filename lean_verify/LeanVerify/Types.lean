-- Grounded in qmoosa-cashfusion (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, src/main.rs)
namespace LeanVerify
def qmoosa_cashfusionUnitCostWei : Nat := 100000
def qmoosa_cashfusionMaxCap : Nat := 10000
def qmoosa_cashfusionDecimals : Nat := 9
inductive QmoosaCashfusionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
