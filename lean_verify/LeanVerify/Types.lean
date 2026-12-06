-- Grounded in somnia-delta-neutral-ai (contracts/SOMDELTAProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_delta_neutral_aiUnitCostWei : Nat := 100000
def somnia_delta_neutral_aiMaxCap : Nat := 10000
def somnia_delta_neutral_aiDecimals : Nat := 9
inductive SomniaDeltaNeutralAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
