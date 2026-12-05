import LeanVerify.Invariants
namespace LeanVerify
theorem privkyc_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privkyc_lensMint st amt val = none := by
  simp [privkyc_lensMint, hLock]

theorem privkyc_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privkyc_lensUnitCostWei) : privkyc_lensMint st amt val = none := by
  unfold privkyc_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem privkyc_lens_zero_owner_rejected (st : ContractState) :
    privkyc_lensAcceptOwner st 0 = none := by
  simp [privkyc_lensAcceptOwner]
end LeanVerify
