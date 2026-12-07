-- Grounded in quark-gluon-plasma-pool (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quark_gluon_plasma_poolUnitCostWei : Nat := 100000
def quark_gluon_plasma_poolMaxCap : Nat := 10000
def quark_gluon_plasma_poolDecimals : Nat := 18
inductive QuarkGluonPlasmaPoolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
