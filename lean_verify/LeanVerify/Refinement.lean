import LeanVerify.Correctness
namespace LeanVerify
def namex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (namex_runMint namex_runInit 2 (2 * namex_runUnitCostWei)).isSome = true := by decide
example : namex_runMint { namex_runInit with locked := 2 } 1 namex_runUnitCostWei = none := by decide
example : namex_runAcceptOwner namex_runInit 0 = none := by decide
end LeanVerify
