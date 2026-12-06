-- Grounded in holographic-boundary-sync (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def holographic_boundary_syncUnitCostWei : Nat := 100000
def holographic_boundary_syncMaxCap : Nat := 10000
def holographic_boundary_syncDecimals : Nat := 18
inductive HolographicBoundarySyncErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
