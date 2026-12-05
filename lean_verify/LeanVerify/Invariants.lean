import LeanVerify.Transitions
namespace LeanVerify
def intentx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= intentx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
