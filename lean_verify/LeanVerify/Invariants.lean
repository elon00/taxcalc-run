import LeanVerify.Transitions
namespace LeanVerify
def taxcalc_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taxcalc_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
