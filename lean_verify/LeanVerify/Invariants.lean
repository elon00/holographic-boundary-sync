import LeanVerify.Transitions
namespace LeanVerify
def holographic_boundary_syncSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= holographic_boundary_syncMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
