-- Grounded in cyberdyne-containment-kernel (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cyberdyne_containment_kernelUnitCostWei : Nat := 100000
def cyberdyne_containment_kernelMaxCap : Nat := 10000
def cyberdyne_containment_kernelDecimals : Nat := 18
inductive CyberdyneContainmentKernelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
