import LeanVerify.Transitions
namespace LeanVerify
def prophetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prophetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
