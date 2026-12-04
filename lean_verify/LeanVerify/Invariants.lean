import LeanVerify.Transitions
namespace LeanVerify
def balladSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= balladMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
