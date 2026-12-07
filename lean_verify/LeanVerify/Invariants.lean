import LeanVerify.Transitions
namespace LeanVerify
def coyote_trickster_fuzzerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= coyote_trickster_fuzzerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
