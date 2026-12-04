import LeanVerify.Correctness
namespace LeanVerify
def depingateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (depingateMint depingateInit 2 (2 * depingateUnitCostWei)).isSome = true := by decide
example : depingateMint { depingateInit with locked := 2 } 1 depingateUnitCostWei = none := by decide
example : depingateAcceptOwner depingateInit 0 = none := by decide
end LeanVerify
