import LeanVerify.Correctness
namespace LeanVerify
def holographic_boundary_syncInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (holographic_boundary_syncMint holographic_boundary_syncInit 2 (2 * holographic_boundary_syncUnitCostWei)).isSome = true := by decide
example : holographic_boundary_syncMint { holographic_boundary_syncInit with locked := 2 } 1 holographic_boundary_syncUnitCostWei = none := by decide
example : holographic_boundary_syncAcceptOwner holographic_boundary_syncInit 0 = none := by decide
end LeanVerify
