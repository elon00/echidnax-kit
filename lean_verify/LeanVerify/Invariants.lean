import LeanVerify.Transitions
namespace LeanVerify
def echidnax_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= echidnax_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
