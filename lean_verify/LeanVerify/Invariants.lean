import LeanVerify.Transitions
namespace LeanVerify
def evadeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evadeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
