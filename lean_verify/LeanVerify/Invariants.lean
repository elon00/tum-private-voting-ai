import LeanVerify.Transitions
namespace LeanVerify
def tum_private_voting_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_private_voting_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
