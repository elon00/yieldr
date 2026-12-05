import LeanVerify.Transitions
namespace LeanVerify
def yieldrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yieldrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
