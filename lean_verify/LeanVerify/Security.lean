import LeanVerify.Invariants
namespace LeanVerify
theorem markx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : markxMint st amt val = none := by
  simp [markxMint, hLock]

theorem markx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * markxUnitCostWei) : markxMint st amt val = none := by
  unfold markxMint
  simp [Nat.not_le_of_lt hUnder]

theorem markx_zero_owner_rejected (st : ContractState) :
    markxAcceptOwner st 0 = none := by
  simp [markxAcceptOwner]
end LeanVerify
