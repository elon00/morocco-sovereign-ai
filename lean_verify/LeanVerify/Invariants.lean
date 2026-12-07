import LeanVerify.Transitions
namespace LeanVerify
def morocco_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= morocco_sovereign_aiQuotaCap
end LeanVerify
