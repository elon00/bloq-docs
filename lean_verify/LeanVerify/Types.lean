-- Grounded in bloq-docs (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def bloq_docsUnitCostWei : Nat := 100000
def bloq_docsMaxCap : Nat := 10000
def bloq_docsDecimals : Nat := 18
inductive BloqDocsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
