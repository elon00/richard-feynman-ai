import LeanVerify.Transitions
namespace LeanVerify
def richard_feynman_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= richard_feynman_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
