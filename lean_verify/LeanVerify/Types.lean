-- Grounded in hermes-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hermes_lensUnitCostWei : Nat := 100000
def hermes_lensMaxCap : Nat := 10000
def hermes_lensDecimals : Nat := 18
inductive HermesLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
