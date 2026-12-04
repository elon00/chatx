import LeanVerify.Transitions
namespace LeanVerify
def chatxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chatxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
