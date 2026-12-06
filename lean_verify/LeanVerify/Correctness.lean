import LeanVerify.Security
namespace LeanVerify
theorem cyberdyne_containment_kernel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cyberdyne_containment_kernelMint st amt val = some st') :
    st'.totalSupply <= cyberdyne_containment_kernelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cyberdyne_containment_kernelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cyberdyne_containment_kernel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cyberdyne_containment_kernelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cyberdyne_containment_kernelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
