import LeanVerify.Invariants
namespace LeanVerify
theorem prophet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prophetMint st amt val = none := by
  simp [prophetMint, hLock]

theorem prophet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prophetUnitCostWei) : prophetMint st amt val = none := by
  unfold prophetMint
  simp [Nat.not_le_of_lt hUnder]

theorem prophet_zero_owner_rejected (st : ContractState) :
    prophetAcceptOwner st 0 = none := by
  simp [prophetAcceptOwner]
end LeanVerify
