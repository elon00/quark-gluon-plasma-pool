import LeanVerify.State
namespace LeanVerify
def quark_gluon_plasma_poolMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * quark_gluon_plasma_poolUnitCostWei then none
  else if st.totalSupply + amount > quark_gluon_plasma_poolMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def quark_gluon_plasma_poolAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
