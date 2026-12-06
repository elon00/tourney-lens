-- Grounded in tourney-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tourney_lensUnitCostWei : Nat := 100000
def tourney_lensMaxCap : Nat := 10000
def tourney_lensDecimals : Nat := 18
inductive TourneyLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
