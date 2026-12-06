import LeanVerify.Transitions
namespace LeanVerify
def actiniaria_anemone_catcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= actiniaria_anemone_catcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
