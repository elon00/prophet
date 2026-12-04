import LeanVerify.Correctness
namespace LeanVerify
def prophetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prophetMint prophetInit 2 (2 * prophetUnitCostWei)).isSome = true := by decide
example : prophetMint { prophetInit with locked := 2 } 1 prophetUnitCostWei = none := by decide
example : prophetAcceptOwner prophetInit 0 = none := by decide
end LeanVerify
