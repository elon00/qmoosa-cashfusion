import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_cashfusionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_cashfusionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
