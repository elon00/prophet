import LeanVerify.Security
namespace LeanVerify
theorem prophet_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : prophetMint st amt val = some st') :
    st'.totalSupply <= prophetMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold prophetMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem prophet_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : prophetMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold prophetMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
