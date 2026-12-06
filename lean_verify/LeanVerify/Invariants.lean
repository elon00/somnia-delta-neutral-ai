import LeanVerify.Transitions
namespace LeanVerify
def somnia_delta_neutral_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_delta_neutral_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
