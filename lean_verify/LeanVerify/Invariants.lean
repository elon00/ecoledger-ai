import LeanVerify.Transitions
namespace LeanVerify
def ecoledger_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= ecoledger_aiQuotaCap
end LeanVerify
