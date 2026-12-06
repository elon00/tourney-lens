import LeanVerify.Correctness
namespace LeanVerify
def tourney_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tourney_lensMint tourney_lensInit 2 (2 * tourney_lensUnitCostWei)).isSome = true := by decide
example : tourney_lensMint { tourney_lensInit with locked := 2 } 1 tourney_lensUnitCostWei = none := by decide
example : tourney_lensAcceptOwner tourney_lensInit 0 = none := by decide
end LeanVerify
