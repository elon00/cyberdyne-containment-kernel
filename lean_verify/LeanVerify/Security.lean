import LeanVerify.Invariants
namespace LeanVerify
theorem cyberdyne_containment_kernel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cyberdyne_containment_kernelMint st amt val = none := by
  simp [cyberdyne_containment_kernelMint, hLock]

theorem cyberdyne_containment_kernel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cyberdyne_containment_kernelUnitCostWei) : cyberdyne_containment_kernelMint st amt val = none := by
  unfold cyberdyne_containment_kernelMint
  simp [Nat.not_le_of_lt hUnder]

theorem cyberdyne_containment_kernel_zero_owner_rejected (st : ContractState) :
    cyberdyne_containment_kernelAcceptOwner st 0 = none := by
  simp [cyberdyne_containment_kernelAcceptOwner]
end LeanVerify
