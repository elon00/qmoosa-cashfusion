import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_cashfusion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_cashfusionMint st amt val = none := by
  simp [qmoosa_cashfusionMint, hLock]

theorem qmoosa_cashfusion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_cashfusionUnitCostWei) : qmoosa_cashfusionMint st amt val = none := by
  unfold qmoosa_cashfusionMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_cashfusion_zero_owner_rejected (st : ContractState) :
    qmoosa_cashfusionAcceptOwner st 0 = none := by
  simp [qmoosa_cashfusionAcceptOwner]
end LeanVerify
