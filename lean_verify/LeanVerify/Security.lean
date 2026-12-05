import LeanVerify.Invariants
namespace LeanVerify
theorem veribuild_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veribuildMint st amt val = none := by
  simp [veribuildMint, hLock]

theorem veribuild_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veribuildUnitCostWei) : veribuildMint st amt val = none := by
  unfold veribuildMint
  simp [Nat.not_le_of_lt hUnder]

theorem veribuild_zero_owner_rejected (st : ContractState) :
    veribuildAcceptOwner st 0 = none := by
  simp [veribuildAcceptOwner]
end LeanVerify
