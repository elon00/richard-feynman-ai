-- Grounded in richard-feynman-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def richard_feynman_aiUnitCostWei : Nat := 1
def richard_feynman_aiMaxCap : Nat := 10000
def richard_feynman_aiDecimals : Nat := 9
inductive RichardFeynmanAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
