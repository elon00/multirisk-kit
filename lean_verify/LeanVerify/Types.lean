-- Grounded in multirisk-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multirisk_kitUnitCostWei : Nat := 100000
def multirisk_kitMaxCap : Nat := 10000
def multirisk_kitDecimals : Nat := 18
inductive MultiriskKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
