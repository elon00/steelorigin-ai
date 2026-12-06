-- Grounded in steelorigin-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def steelorigin_aiQuotaCap : Nat := 10000
def steelorigin_aiEpochUnit : Nat := 100000
inductive SteeloriginAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
