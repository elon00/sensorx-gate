import LeanVerify.Transitions
namespace LeanVerify
def sensorx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sensorx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
