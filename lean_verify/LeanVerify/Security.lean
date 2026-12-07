import LeanVerify.Invariants
namespace LeanVerify
theorem quark_gluon_plasma_pool_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quark_gluon_plasma_poolMint st amt val = none := by
  simp [quark_gluon_plasma_poolMint, hLock]

theorem quark_gluon_plasma_pool_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quark_gluon_plasma_poolUnitCostWei) : quark_gluon_plasma_poolMint st amt val = none := by
  unfold quark_gluon_plasma_poolMint
  simp [Nat.not_le_of_lt hUnder]

theorem quark_gluon_plasma_pool_zero_owner_rejected (st : ContractState) :
    quark_gluon_plasma_poolAcceptOwner st 0 = none := by
  simp [quark_gluon_plasma_poolAcceptOwner]
end LeanVerify
