import LeanVerify.Invariants
namespace LeanVerify
theorem morocco_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : morocco_sovereign_aiExecute st n c sig = none := by
  simp [morocco_sovereign_aiExecute, hP]

theorem morocco_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    morocco_sovereign_aiExecute st n c false = none := by
  simp [morocco_sovereign_aiExecute]

theorem morocco_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : morocco_sovereign_aiExecute st n c sig = none := by
  unfold morocco_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
