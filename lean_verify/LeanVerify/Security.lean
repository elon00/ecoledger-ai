import LeanVerify.Invariants
namespace LeanVerify
theorem ecoledger_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : ecoledger_aiExecute st n c sig = none := by
  simp [ecoledger_aiExecute, hP]

theorem ecoledger_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    ecoledger_aiExecute st n c false = none := by
  simp [ecoledger_aiExecute]

theorem ecoledger_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : ecoledger_aiExecute st n c sig = none := by
  unfold ecoledger_aiExecute
  rw [hSeen]
  simp
end LeanVerify
