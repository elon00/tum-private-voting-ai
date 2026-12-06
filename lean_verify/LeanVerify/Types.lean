-- Grounded in tum-private-voting-ai (contracts/TUMVOTEProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_private_voting_aiUnitCostWei : Nat := 100000
def tum_private_voting_aiMaxCap : Nat := 10000
def tum_private_voting_aiDecimals : Nat := 9
inductive TumPrivateVotingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
