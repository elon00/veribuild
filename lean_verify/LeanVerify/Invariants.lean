import LeanVerify.Transitions
namespace LeanVerify
def veribuildSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veribuildMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
