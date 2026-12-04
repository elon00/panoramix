import LeanVerify.Correctness
namespace LeanVerify
def panoramixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (panoramixMint panoramixInit 2 (2 * panoramixUnitCostWei)).isSome = true := by decide
example : panoramixMint { panoramixInit with locked := 2 } 1 panoramixUnitCostWei = none := by decide
example : panoramixAcceptOwner panoramixInit 0 = none := by decide
end LeanVerify
