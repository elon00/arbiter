import LeanVerify.Transitions
namespace LeanVerify
def arbiterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arbiterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
