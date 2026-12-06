import LeanVerify.Correctness
namespace LeanVerify
def actiniaria_anemone_catcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (actiniaria_anemone_catcherMint actiniaria_anemone_catcherInit 2 (2 * actiniaria_anemone_catcherUnitCostWei)).isSome = true := by decide
example : actiniaria_anemone_catcherMint { actiniaria_anemone_catcherInit with locked := 2 } 1 actiniaria_anemone_catcherUnitCostWei = none := by decide
example : actiniaria_anemone_catcherAcceptOwner actiniaria_anemone_catcherInit 0 = none := by decide
end LeanVerify
