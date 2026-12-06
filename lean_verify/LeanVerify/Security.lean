import LeanVerify.Invariants
namespace LeanVerify
theorem sensorx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sensorx_gateMint st amt val = none := by
  simp [sensorx_gateMint, hLock]

theorem sensorx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sensorx_gateUnitCostWei) : sensorx_gateMint st amt val = none := by
  unfold sensorx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem sensorx_gate_zero_owner_rejected (st : ContractState) :
    sensorx_gateAcceptOwner st 0 = none := by
  simp [sensorx_gateAcceptOwner]
end LeanVerify
