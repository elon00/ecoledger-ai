-- Grounded in ecoledger-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def ecoledger_aiQuotaCap : Nat := 10000
def ecoledger_aiEpochUnit : Nat := 100000
inductive EcoledgerAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
