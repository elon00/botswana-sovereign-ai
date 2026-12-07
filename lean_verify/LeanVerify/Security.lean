import LeanVerify.Invariants
namespace LeanVerify
theorem botswana_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : botswana_sovereign_aiExecute st n c sig = none := by
  simp [botswana_sovereign_aiExecute, hP]

theorem botswana_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    botswana_sovereign_aiExecute st n c false = none := by
  simp [botswana_sovereign_aiExecute]

theorem botswana_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : botswana_sovereign_aiExecute st n c sig = none := by
  unfold botswana_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
