import LeanVerify.Invariants
namespace LeanVerify
theorem ballad_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : balladMint st amt val = none := by
  simp [balladMint, hLock]

theorem ballad_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * balladUnitCostWei) : balladMint st amt val = none := by
  unfold balladMint
  simp [Nat.not_le_of_lt hUnder]

theorem ballad_zero_owner_rejected (st : ContractState) :
    balladAcceptOwner st 0 = none := by
  simp [balladAcceptOwner]
end LeanVerify
