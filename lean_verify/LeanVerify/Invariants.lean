import LeanVerify.Transitions
namespace LeanVerify
def wasmxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wasmxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
