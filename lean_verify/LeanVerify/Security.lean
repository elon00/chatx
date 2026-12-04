import LeanVerify.Invariants
namespace LeanVerify
theorem chatx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chatxMint st amt val = none := by
  simp [chatxMint, hLock]

theorem chatx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chatxUnitCostWei) : chatxMint st amt val = none := by
  unfold chatxMint
  simp [Nat.not_le_of_lt hUnder]

theorem chatx_zero_owner_rejected (st : ContractState) :
    chatxAcceptOwner st 0 = none := by
  simp [chatxAcceptOwner]
end LeanVerify
