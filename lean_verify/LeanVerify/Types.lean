-- Grounded in veribuild (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veribuildUnitCostWei : Nat := 100000
def veribuildMaxCap : Nat := 10000
def veribuildDecimals : Nat := 18
inductive VeribuildErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
