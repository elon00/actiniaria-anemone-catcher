-- Grounded in actiniaria-anemone-catcher (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def actiniaria_anemone_catcherUnitCostWei : Nat := 100000
def actiniaria_anemone_catcherMaxCap : Nat := 10000
def actiniaria_anemone_catcherDecimals : Nat := 18
inductive ActiniariaAnemoneCatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
