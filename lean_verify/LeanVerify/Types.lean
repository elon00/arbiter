-- Grounded in arbiter (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arbiterUnitCostWei : Nat := 100000
def arbiterMaxCap : Nat := 10000
def arbiterDecimals : Nat := 18
inductive ArbiterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
