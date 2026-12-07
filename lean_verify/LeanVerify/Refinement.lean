import LeanVerify.Correctness
namespace LeanVerify
def elephas_memory_hierarchyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elephas_memory_hierarchyMint elephas_memory_hierarchyInit 2 (2 * elephas_memory_hierarchyUnitCostWei)).isSome = true := by decide
example : elephas_memory_hierarchyMint { elephas_memory_hierarchyInit with locked := 2 } 1 elephas_memory_hierarchyUnitCostWei = none := by decide
example : elephas_memory_hierarchyAcceptOwner elephas_memory_hierarchyInit 0 = none := by decide
end LeanVerify
