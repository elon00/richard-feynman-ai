import LeanVerify.Correctness
namespace LeanVerify
def richard_feynman_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (richard_feynman_aiMint richard_feynman_aiInit 2 (2 * richard_feynman_aiUnitCostWei)).isSome = true := by decide
example : richard_feynman_aiMint { richard_feynman_aiInit with locked := 2 } 1 richard_feynman_aiUnitCostWei = none := by decide
example : richard_feynman_aiAcceptOwner richard_feynman_aiInit 0 = none := by decide
end LeanVerify
