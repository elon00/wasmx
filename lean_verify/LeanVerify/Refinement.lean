import LeanVerify.Correctness
namespace LeanVerify
def wasmxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wasmxMint wasmxInit 2 (2 * wasmxUnitCostWei)).isSome = true := by decide
example : wasmxMint { wasmxInit with locked := 2 } 1 wasmxUnitCostWei = none := by decide
example : wasmxAcceptOwner wasmxInit 0 = none := by decide
end LeanVerify
