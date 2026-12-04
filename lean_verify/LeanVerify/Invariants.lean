import LeanVerify.Transitions
namespace LeanVerify
def mendSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mendMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
