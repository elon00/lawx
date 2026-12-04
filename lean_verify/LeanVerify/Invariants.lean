import LeanVerify.Transitions
namespace LeanVerify
def lawxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lawxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
