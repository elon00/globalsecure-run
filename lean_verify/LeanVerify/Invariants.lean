import LeanVerify.Transitions
namespace LeanVerify
def globalsecure_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= globalsecure_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
