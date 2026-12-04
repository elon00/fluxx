import LeanVerify.Transitions
namespace LeanVerify
def fluxxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fluxxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
