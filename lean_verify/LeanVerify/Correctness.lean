import LeanVerify.Security
namespace LeanVerify
theorem quark_gluon_plasma_pool_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : quark_gluon_plasma_poolMint st amt val = some st') :
    st'.totalSupply <= quark_gluon_plasma_poolMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold quark_gluon_plasma_poolMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem quark_gluon_plasma_pool_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : quark_gluon_plasma_poolMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold quark_gluon_plasma_poolMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
