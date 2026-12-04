import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_cashfusionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_cashfusionMint qmoosa_cashfusionInit 2 (2 * qmoosa_cashfusionUnitCostWei)).isSome = true := by decide
example : qmoosa_cashfusionMint { qmoosa_cashfusionInit with locked := 2 } 1 qmoosa_cashfusionUnitCostWei = none := by decide
example : qmoosa_cashfusionAcceptOwner qmoosa_cashfusionInit 0 = none := by decide
end LeanVerify
