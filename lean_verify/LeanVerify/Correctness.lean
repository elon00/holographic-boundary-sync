import LeanVerify.Security
namespace LeanVerify
theorem holographic_boundary_sync_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : holographic_boundary_syncMint st amt val = some st') :
    st'.totalSupply <= holographic_boundary_syncMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold holographic_boundary_syncMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem holographic_boundary_sync_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : holographic_boundary_syncMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold holographic_boundary_syncMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
