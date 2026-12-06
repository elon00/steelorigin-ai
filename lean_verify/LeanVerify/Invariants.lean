import LeanVerify.Transitions
namespace LeanVerify
def steelorigin_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= steelorigin_aiQuotaCap
end LeanVerify
