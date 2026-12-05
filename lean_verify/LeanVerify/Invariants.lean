import LeanVerify.Transitions
namespace LeanVerify
def namex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= namex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
