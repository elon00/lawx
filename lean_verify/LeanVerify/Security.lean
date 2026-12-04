import LeanVerify.Invariants
namespace LeanVerify
theorem lawx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lawxMint st amt val = none := by
  simp [lawxMint, hLock]

theorem lawx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lawxUnitCostWei) : lawxMint st amt val = none := by
  unfold lawxMint
  simp [Nat.not_le_of_lt hUnder]

theorem lawx_zero_owner_rejected (st : ContractState) :
    lawxAcceptOwner st 0 = none := by
  simp [lawxAcceptOwner]
end LeanVerify
