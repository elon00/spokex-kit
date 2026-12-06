import LeanVerify.Transitions
namespace LeanVerify
def spokex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spokex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
