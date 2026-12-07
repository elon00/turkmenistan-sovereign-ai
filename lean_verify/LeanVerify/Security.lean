import LeanVerify.Invariants
namespace LeanVerify
theorem turkmenistan_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : turkmenistan_sovereign_aiExecute st n c sig = none := by
  simp [turkmenistan_sovereign_aiExecute, hP]

theorem turkmenistan_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    turkmenistan_sovereign_aiExecute st n c false = none := by
  simp [turkmenistan_sovereign_aiExecute]

theorem turkmenistan_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : turkmenistan_sovereign_aiExecute st n c sig = none := by
  unfold turkmenistan_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
