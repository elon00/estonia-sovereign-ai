import LeanVerify.Transitions
namespace LeanVerify
def estonia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= estonia_sovereign_aiQuotaCap
end LeanVerify
