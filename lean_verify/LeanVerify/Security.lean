import LeanVerify.Invariants
namespace LeanVerify
theorem steelorigin_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : steelorigin_aiExecute st n c sig = none := by
  simp [steelorigin_aiExecute, hP]

theorem steelorigin_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    steelorigin_aiExecute st n c false = none := by
  simp [steelorigin_aiExecute]

theorem steelorigin_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : steelorigin_aiExecute st n c sig = none := by
  unfold steelorigin_aiExecute
  rw [hSeen]
  simp
end LeanVerify
