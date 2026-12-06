import LeanVerify.Invariants
namespace LeanVerify
theorem richard_feynman_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : richard_feynman_aiMint st amt val = none := by
  simp [richard_feynman_aiMint, hLock]

theorem richard_feynman_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * richard_feynman_aiUnitCostWei) : richard_feynman_aiMint st amt val = none := by
  unfold richard_feynman_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem richard_feynman_ai_zero_owner_rejected (st : ContractState) :
    richard_feynman_aiAcceptOwner st 0 = none := by
  simp [richard_feynman_aiAcceptOwner]
end LeanVerify
