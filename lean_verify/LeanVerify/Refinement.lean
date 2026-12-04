import LeanVerify.Correctness
namespace LeanVerify
def bloq_docsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bloq_docsMint bloq_docsInit 2 (2 * bloq_docsUnitCostWei)).isSome = true := by decide
example : bloq_docsMint { bloq_docsInit with locked := 2 } 1 bloq_docsUnitCostWei = none := by decide
example : bloq_docsAcceptOwner bloq_docsInit 0 = none := by decide
end LeanVerify
