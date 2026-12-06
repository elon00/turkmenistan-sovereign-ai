import LeanVerify.Transitions
namespace LeanVerify
def turkmenistan_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= turkmenistan_sovereign_aiQuotaCap
end LeanVerify
