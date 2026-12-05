import LeanVerify.Transitions
namespace LeanVerify
def privkyc_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privkyc_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
