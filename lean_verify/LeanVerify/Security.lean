import LeanVerify.Invariants
namespace LeanVerify
theorem wasmx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wasmxMint st amt val = none := by
  simp [wasmxMint, hLock]

theorem wasmx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wasmxUnitCostWei) : wasmxMint st amt val = none := by
  unfold wasmxMint
  simp [Nat.not_le_of_lt hUnder]

theorem wasmx_zero_owner_rejected (st : ContractState) :
    wasmxAcceptOwner st 0 = none := by
  simp [wasmxAcceptOwner]
end LeanVerify
