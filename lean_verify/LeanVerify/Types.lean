-- Grounded in elephas-memory-hierarchy (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elephas_memory_hierarchyUnitCostWei : Nat := 100000
def elephas_memory_hierarchyMaxCap : Nat := 10000
def elephas_memory_hierarchyDecimals : Nat := 18
inductive ElephasMemoryHierarchyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
