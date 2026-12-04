import LeanVerify.Security
namespace LeanVerify
theorem wasmx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : wasmxMint st amt val = some st') :
    st'.totalSupply <= wasmxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold wasmxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem wasmx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : wasmxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold wasmxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
