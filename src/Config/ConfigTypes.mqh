#ifndef ILTE_CONFIG_TYPES_MQH
#define ILTE_CONFIG_TYPES_MQH

#include "../Logging/LogLevel.mqh"

struct SILTEGeneralConfig
{
   long magic_number;
   bool ea_enabled;
   bool debug_mode;
};

struct SILTERiskConfig
{
   double risk_percent;
   double reward_risk;
};

struct SILTEEngineConfig
{
   bool process_new_bar_only;
};

struct SILTELoggingConfig
{
   ENUM_ILTE_LOG_LEVEL minimum_level;
   bool console_enabled;
   bool file_enabled;
   string file_name;
};

struct SILTEEnvironmentState
{
   bool terminal_connected;
   bool terminal_trade_allowed;
   bool account_trade_allowed;
   bool expert_trade_allowed;
   bool symbol_selected;
   bool symbol_synchronized;
   long terminal_build;
   long account_leverage;
};

#endif
