import LeanVerify.Invariants
namespace LeanVerify
theorem estonia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : estonia_sovereign_aiExecute st n c sig = none := by
  simp [estonia_sovereign_aiExecute, hP]

theorem estonia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    estonia_sovereign_aiExecute st n c false = none := by
  simp [estonia_sovereign_aiExecute]

theorem estonia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : estonia_sovereign_aiExecute st n c sig = none := by
  unfold estonia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
