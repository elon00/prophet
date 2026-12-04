-- Grounded in prophet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prophetUnitCostWei : Nat := 1
def prophetMaxCap : Nat := 10000
def prophetDecimals : Nat := 9
inductive ProphetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
