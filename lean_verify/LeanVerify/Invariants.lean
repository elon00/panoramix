import LeanVerify.Transitions
namespace LeanVerify
def panoramixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= panoramixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
