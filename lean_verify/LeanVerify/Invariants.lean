import LeanVerify.Transitions
namespace LeanVerify
def markxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= markxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
