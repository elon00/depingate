import LeanVerify.Transitions
namespace LeanVerify
def depingateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= depingateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
