import LeanVerify.Invariants
namespace LeanVerify
theorem coyote_trickster_fuzzer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : coyote_trickster_fuzzerMint st amt val = none := by
  simp [coyote_trickster_fuzzerMint, hLock]

theorem coyote_trickster_fuzzer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * coyote_trickster_fuzzerUnitCostWei) : coyote_trickster_fuzzerMint st amt val = none := by
  unfold coyote_trickster_fuzzerMint
  simp [Nat.not_le_of_lt hUnder]

theorem coyote_trickster_fuzzer_zero_owner_rejected (st : ContractState) :
    coyote_trickster_fuzzerAcceptOwner st 0 = none := by
  simp [coyote_trickster_fuzzerAcceptOwner]
end LeanVerify
