import LeanVerify.Transitions
namespace LeanVerify
def botswana_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= botswana_sovereign_aiQuotaCap
end LeanVerify
