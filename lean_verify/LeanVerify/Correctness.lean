import LeanVerify.Security
namespace LeanVerify
theorem spokex_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : spokex_kitMint st amt val = some st') :
    st'.totalSupply <= spokex_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold spokex_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem spokex_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : spokex_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold spokex_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
