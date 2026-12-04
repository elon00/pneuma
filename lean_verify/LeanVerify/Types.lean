-- Grounded in pneuma (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pneumaUnitCostWei : Nat := 1
def pneumaMaxCap : Nat := 10000
def pneumaDecimals : Nat := 9
inductive PneumaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
