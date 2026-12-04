import LeanVerify.Invariants
namespace LeanVerify
theorem arbiter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arbiterMint st amt val = none := by
  simp [arbiterMint, hLock]

theorem arbiter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arbiterUnitCostWei) : arbiterMint st amt val = none := by
  unfold arbiterMint
  simp [Nat.not_le_of_lt hUnder]

theorem arbiter_zero_owner_rejected (st : ContractState) :
    arbiterAcceptOwner st 0 = none := by
  simp [arbiterAcceptOwner]
end LeanVerify
