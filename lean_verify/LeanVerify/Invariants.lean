import LeanVerify.Transitions
namespace LeanVerify
def tourney_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tourney_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
