import LeanVerify.Transitions
namespace LeanVerify
def cyberdyne_containment_kernelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cyberdyne_containment_kernelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
