import LeanVerify.Invariants
namespace LeanVerify
theorem holographic_boundary_sync_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : holographic_boundary_syncMint st amt val = none := by
  simp [holographic_boundary_syncMint, hLock]

theorem holographic_boundary_sync_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * holographic_boundary_syncUnitCostWei) : holographic_boundary_syncMint st amt val = none := by
  unfold holographic_boundary_syncMint
  simp [Nat.not_le_of_lt hUnder]

theorem holographic_boundary_sync_zero_owner_rejected (st : ContractState) :
    holographic_boundary_syncAcceptOwner st 0 = none := by
  simp [holographic_boundary_syncAcceptOwner]
end LeanVerify
