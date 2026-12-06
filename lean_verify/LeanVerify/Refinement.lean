import LeanVerify.Correctness
namespace LeanVerify
def quark_gluon_plasma_poolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quark_gluon_plasma_poolMint quark_gluon_plasma_poolInit 2 (2 * quark_gluon_plasma_poolUnitCostWei)).isSome = true := by decide
example : quark_gluon_plasma_poolMint { quark_gluon_plasma_poolInit with locked := 2 } 1 quark_gluon_plasma_poolUnitCostWei = none := by decide
example : quark_gluon_plasma_poolAcceptOwner quark_gluon_plasma_poolInit 0 = none := by decide
end LeanVerify
