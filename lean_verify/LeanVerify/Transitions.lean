import LeanVerify.State
namespace LeanVerify
def cyberdyne_containment_kernelMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * cyberdyne_containment_kernelUnitCostWei then none
  else if st.totalSupply + amount > cyberdyne_containment_kernelMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def cyberdyne_containment_kernelAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
