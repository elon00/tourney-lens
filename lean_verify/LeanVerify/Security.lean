import LeanVerify.Invariants
namespace LeanVerify
theorem tourney_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tourney_lensMint st amt val = none := by
  simp [tourney_lensMint, hLock]

theorem tourney_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tourney_lensUnitCostWei) : tourney_lensMint st amt val = none := by
  unfold tourney_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem tourney_lens_zero_owner_rejected (st : ContractState) :
    tourney_lensAcceptOwner st 0 = none := by
  simp [tourney_lensAcceptOwner]
end LeanVerify
