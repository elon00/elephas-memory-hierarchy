import LeanVerify.Transitions
namespace LeanVerify
def elephas_memory_hierarchySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elephas_memory_hierarchyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
