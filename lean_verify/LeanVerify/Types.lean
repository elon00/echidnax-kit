-- Grounded in echidnax-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def echidnax_kitUnitCostWei : Nat := 100000
def echidnax_kitMaxCap : Nat := 10000
def echidnax_kitDecimals : Nat := 18
inductive EchidnaxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
