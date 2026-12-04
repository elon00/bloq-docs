import LeanVerify.Transitions
namespace LeanVerify
def bloq_docsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bloq_docsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
