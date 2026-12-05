-- Grounded in privkyc-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def privkyc_lensUnitCostWei : Nat := 100000
def privkyc_lensMaxCap : Nat := 10000
def privkyc_lensDecimals : Nat := 18
inductive PrivkycLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
