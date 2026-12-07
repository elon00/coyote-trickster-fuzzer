import LeanVerify.Correctness
namespace LeanVerify
def coyote_trickster_fuzzerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (coyote_trickster_fuzzerMint coyote_trickster_fuzzerInit 2 (2 * coyote_trickster_fuzzerUnitCostWei)).isSome = true := by decide
example : coyote_trickster_fuzzerMint { coyote_trickster_fuzzerInit with locked := 2 } 1 coyote_trickster_fuzzerUnitCostWei = none := by decide
example : coyote_trickster_fuzzerAcceptOwner coyote_trickster_fuzzerInit 0 = none := by decide
end LeanVerify
