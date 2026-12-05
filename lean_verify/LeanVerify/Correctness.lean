import LeanVerify.Security
namespace LeanVerify
theorem multirisk_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : multirisk_kitMint st amt val = some st') :
    st'.totalSupply <= multirisk_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold multirisk_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem multirisk_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : multirisk_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold multirisk_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
