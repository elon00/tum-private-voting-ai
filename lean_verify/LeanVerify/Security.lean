import LeanVerify.Invariants
namespace LeanVerify
theorem tum_private_voting_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_private_voting_aiMint st amt val = none := by
  simp [tum_private_voting_aiMint, hLock]

theorem tum_private_voting_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_private_voting_aiUnitCostWei) : tum_private_voting_aiMint st amt val = none := by
  unfold tum_private_voting_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_private_voting_ai_zero_owner_rejected (st : ContractState) :
    tum_private_voting_aiAcceptOwner st 0 = none := by
  simp [tum_private_voting_aiAcceptOwner]
end LeanVerify
