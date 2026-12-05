import LeanVerify.Correctness
namespace LeanVerify
def quadratix_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quadratix_gateMint quadratix_gateInit 2 (2 * quadratix_gateUnitCostWei)).isSome = true := by decide
example : quadratix_gateMint { quadratix_gateInit with locked := 2 } 1 quadratix_gateUnitCostWei = none := by decide
example : quadratix_gateAcceptOwner quadratix_gateInit 0 = none := by decide
end LeanVerify
