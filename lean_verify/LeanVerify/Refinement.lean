import LeanVerify.Correctness
namespace LeanVerify
def cyberdyne_containment_kernelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cyberdyne_containment_kernelMint cyberdyne_containment_kernelInit 2 (2 * cyberdyne_containment_kernelUnitCostWei)).isSome = true := by decide
example : cyberdyne_containment_kernelMint { cyberdyne_containment_kernelInit with locked := 2 } 1 cyberdyne_containment_kernelUnitCostWei = none := by decide
example : cyberdyne_containment_kernelAcceptOwner cyberdyne_containment_kernelInit 0 = none := by decide
end LeanVerify
