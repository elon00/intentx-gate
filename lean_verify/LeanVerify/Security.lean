import LeanVerify.Invariants
namespace LeanVerify
theorem intentx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : intentx_gateMint st amt val = none := by
  simp [intentx_gateMint, hLock]

theorem intentx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * intentx_gateUnitCostWei) : intentx_gateMint st amt val = none := by
  unfold intentx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem intentx_gate_zero_owner_rejected (st : ContractState) :
    intentx_gateAcceptOwner st 0 = none := by
  simp [intentx_gateAcceptOwner]
end LeanVerify
