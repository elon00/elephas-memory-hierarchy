import LeanVerify.Invariants
namespace LeanVerify
theorem elephas_memory_hierarchy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elephas_memory_hierarchyMint st amt val = none := by
  simp [elephas_memory_hierarchyMint, hLock]

theorem elephas_memory_hierarchy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elephas_memory_hierarchyUnitCostWei) : elephas_memory_hierarchyMint st amt val = none := by
  unfold elephas_memory_hierarchyMint
  simp [Nat.not_le_of_lt hUnder]

theorem elephas_memory_hierarchy_zero_owner_rejected (st : ContractState) :
    elephas_memory_hierarchyAcceptOwner st 0 = none := by
  simp [elephas_memory_hierarchyAcceptOwner]
end LeanVerify
