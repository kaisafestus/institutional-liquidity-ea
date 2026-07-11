#ifndef ILTE_INPUTS_MQH
#define ILTE_INPUTS_MQH

input group "=== General Settings ==="
input long   InpMagicNumber = 26071101;
input bool   InpEnableEA    = true;
input bool   InpDebugMode   = true;

input group "=== Risk Settings ==="
input double InpRiskPercent = 1.0;
input double InpRewardRisk  = 3.0;

input group "=== Engine Settings ==="
input bool   InpProcessNewBarOnly = true;

#endif
