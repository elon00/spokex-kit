-- Grounded in spokex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spokex_kitUnitCostWei : Nat := 100000
def spokex_kitMaxCap : Nat := 10000
def spokex_kitDecimals : Nat := 18
inductive SpokexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
