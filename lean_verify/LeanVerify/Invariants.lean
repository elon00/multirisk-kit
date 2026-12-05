import LeanVerify.Transitions
namespace LeanVerify
def multirisk_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multirisk_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
