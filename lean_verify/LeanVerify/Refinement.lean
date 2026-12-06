import LeanVerify.Correctness
namespace LeanVerify
def somnia_delta_neutral_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_delta_neutral_aiMint somnia_delta_neutral_aiInit 2 (2 * somnia_delta_neutral_aiUnitCostWei)).isSome = true := by decide
example : somnia_delta_neutral_aiMint { somnia_delta_neutral_aiInit with locked := 2 } 1 somnia_delta_neutral_aiUnitCostWei = none := by decide
example : somnia_delta_neutral_aiAcceptOwner somnia_delta_neutral_aiInit 0 = none := by decide
end LeanVerify
