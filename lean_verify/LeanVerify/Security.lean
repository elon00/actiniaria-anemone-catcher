import LeanVerify.Invariants
namespace LeanVerify
theorem actiniaria_anemone_catcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : actiniaria_anemone_catcherMint st amt val = none := by
  simp [actiniaria_anemone_catcherMint, hLock]

theorem actiniaria_anemone_catcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * actiniaria_anemone_catcherUnitCostWei) : actiniaria_anemone_catcherMint st amt val = none := by
  unfold actiniaria_anemone_catcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem actiniaria_anemone_catcher_zero_owner_rejected (st : ContractState) :
    actiniaria_anemone_catcherAcceptOwner st 0 = none := by
  simp [actiniaria_anemone_catcherAcceptOwner]
end LeanVerify
