import LeanVerify.Correctness
namespace LeanVerify
def pneumaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pneumaMint pneumaInit 2 (2 * pneumaUnitCostWei)).isSome = true := by decide
example : pneumaMint { pneumaInit with locked := 2 } 1 pneumaUnitCostWei = none := by decide
example : pneumaAcceptOwner pneumaInit 0 = none := by decide
end LeanVerify
