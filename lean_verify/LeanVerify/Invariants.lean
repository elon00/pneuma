import LeanVerify.Transitions
namespace LeanVerify
def pneumaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pneumaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
