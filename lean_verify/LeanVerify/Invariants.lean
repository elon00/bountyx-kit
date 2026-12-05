import LeanVerify.Transitions
namespace LeanVerify
def bountyx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bountyx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
