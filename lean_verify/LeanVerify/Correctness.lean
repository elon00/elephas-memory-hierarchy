import LeanVerify.Security
namespace LeanVerify
theorem elephas_memory_hierarchy_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : elephas_memory_hierarchyMint st amt val = some st') :
    st'.totalSupply <= elephas_memory_hierarchyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold elephas_memory_hierarchyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem elephas_memory_hierarchy_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : elephas_memory_hierarchyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold elephas_memory_hierarchyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
