import LeanVerify.Transitions
namespace LeanVerify
def hermes_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hermes_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
