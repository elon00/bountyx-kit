-- Grounded in bountyx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bountyx_kitUnitCostWei : Nat := 100000
def bountyx_kitMaxCap : Nat := 10000
def bountyx_kitDecimals : Nat := 18
inductive BountyxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
