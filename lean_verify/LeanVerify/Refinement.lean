import LeanVerify.Correctness
namespace LeanVerify
def hermes_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hermes_lensMint hermes_lensInit 2 (2 * hermes_lensUnitCostWei)).isSome = true := by decide
example : hermes_lensMint { hermes_lensInit with locked := 2 } 1 hermes_lensUnitCostWei = none := by decide
example : hermes_lensAcceptOwner hermes_lensInit 0 = none := by decide
end LeanVerify
