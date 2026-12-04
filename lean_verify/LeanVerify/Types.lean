-- Grounded in lawx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lawxUnitCostWei : Nat := 1
def lawxMaxCap : Nat := 10000
def lawxDecimals : Nat := 9
inductive LawxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
