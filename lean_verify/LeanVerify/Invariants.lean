import LeanVerify.Transitions
namespace LeanVerify
def quadratix_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quadratix_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
