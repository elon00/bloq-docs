import LeanVerify.Security
namespace LeanVerify
theorem bloq_docs_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bloq_docsMint st amt val = some st') :
    st'.totalSupply <= bloq_docsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bloq_docsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bloq_docs_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bloq_docsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bloq_docsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
