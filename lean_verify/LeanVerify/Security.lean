import LeanVerify.Invariants
namespace LeanVerify
theorem fluxx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fluxxMint st amt val = none := by
  simp [fluxxMint, hLock]

theorem fluxx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fluxxUnitCostWei) : fluxxMint st amt val = none := by
  unfold fluxxMint
  simp [Nat.not_le_of_lt hUnder]

theorem fluxx_zero_owner_rejected (st : ContractState) :
    fluxxAcceptOwner st 0 = none := by
  simp [fluxxAcceptOwner]
end LeanVerify
