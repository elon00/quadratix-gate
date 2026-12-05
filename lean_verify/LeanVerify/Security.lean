import LeanVerify.Invariants
namespace LeanVerify
theorem quadratix_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quadratix_gateMint st amt val = none := by
  simp [quadratix_gateMint, hLock]

theorem quadratix_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quadratix_gateUnitCostWei) : quadratix_gateMint st amt val = none := by
  unfold quadratix_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem quadratix_gate_zero_owner_rejected (st : ContractState) :
    quadratix_gateAcceptOwner st 0 = none := by
  simp [quadratix_gateAcceptOwner]
end LeanVerify
