import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_delta_neutral_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_delta_neutral_aiMint st amt val = none := by
  simp [somnia_delta_neutral_aiMint, hLock]

theorem somnia_delta_neutral_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_delta_neutral_aiUnitCostWei) : somnia_delta_neutral_aiMint st amt val = none := by
  unfold somnia_delta_neutral_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_delta_neutral_ai_zero_owner_rejected (st : ContractState) :
    somnia_delta_neutral_aiAcceptOwner st 0 = none := by
  simp [somnia_delta_neutral_aiAcceptOwner]
end LeanVerify
