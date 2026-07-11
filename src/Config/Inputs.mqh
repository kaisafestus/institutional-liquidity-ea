#ifndef ILTE_INPUTS_MQH
#define ILTE_INPUTS_MQH

#include "../Logging/LogLevel.mqh"

input group "=== General Settings ==="
input long InpMagicNumber = 26071101;
input bool InpEnableEA = true;
input bool InpDebugMode = true;

input group "=== Risk Settings ==="
input double InpRiskPercent = 1.0;
input double InpRewardRisk = 3.0;

input group "=== Engine Settings ==="
input bool InpProcessNewBarOnly = true;

input group "=== Logging Settings ==="
input ENUM_ILTE_LOG_LEVEL InpMinimumLogLevel = ILTE_LOG_DEBUG;
input bool InpConsoleLogging = true;
input bool InpFileLogging = true;
input string InpLogFileName = "ILTE/EngineLog.csv";

#endif
