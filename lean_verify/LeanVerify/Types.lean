-- Grounded in coyote-trickster-fuzzer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def coyote_trickster_fuzzerUnitCostWei : Nat := 100000
def coyote_trickster_fuzzerMaxCap : Nat := 10000
def coyote_trickster_fuzzerDecimals : Nat := 18
inductive CoyoteTricksterFuzzerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
