-- Grounded in wasmx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wasmxUnitCostWei : Nat := 100000
def wasmxMaxCap : Nat := 10000
def wasmxDecimals : Nat := 18
inductive WasmxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
