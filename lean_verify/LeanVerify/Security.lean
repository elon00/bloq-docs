import LeanVerify.Invariants
namespace LeanVerify
theorem bloq_docs_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bloq_docsMint st amt val = none := by
  simp [bloq_docsMint, hLock]

theorem bloq_docs_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bloq_docsUnitCostWei) : bloq_docsMint st amt val = none := by
  unfold bloq_docsMint
  simp [Nat.not_le_of_lt hUnder]

theorem bloq_docs_zero_owner_rejected (st : ContractState) :
    bloq_docsAcceptOwner st 0 = none := by
  simp [bloq_docsAcceptOwner]
end LeanVerify
