import LeanVerify.Transitions
namespace LeanVerify
def quark_gluon_plasma_poolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quark_gluon_plasma_poolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
