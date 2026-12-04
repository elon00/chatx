-- Grounded in chatx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chatxUnitCostWei : Nat := 1
def chatxMaxCap : Nat := 10000
def chatxDecimals : Nat := 9
inductive ChatxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
