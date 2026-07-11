#ifndef ILTE_CONFIG_MQH
#define ILTE_CONFIG_MQH

#include "Inputs.mqh"
#include "ConfigTypes.mqh"

class CConfig
{
private:
   SILTEGeneralConfig m_general;
   SILTERiskConfig m_risk;
   SILTEEngineConfig m_engine;
   SILTELoggingConfig m_logging;

public:
   void Load()
   {
      m_general.magic_number = InpMagicNumber;
      m_general.ea_enabled = InpEnableEA;
      m_general.debug_mode = InpDebugMode;

      m_risk.risk_percent = InpRiskPercent;
      m_risk.reward_risk = InpRewardRisk;

      m_engine.process_new_bar_only = InpProcessNewBarOnly;

      m_logging.minimum_level = InpMinimumLogLevel;
      m_logging.console_enabled = InpConsoleLogging;
      m_logging.file_enabled = InpFileLogging;
      m_logging.file_name = InpLogFileName;
   }

   long MagicNumber() const
   {
      return m_general.magic_number;
   }

   bool EAEnabled() const
   {
      return m_general.ea_enabled;
   }

   bool DebugMode() const
   {
      return m_general.debug_mode;
   }

   double RiskPercent() const
   {
      return m_risk.risk_percent;
   }

   double RewardRisk() const
   {
      return m_risk.reward_risk;
   }

   bool ProcessNewBarOnly() const
   {
      return m_engine.process_new_bar_only;
   }

   ENUM_ILTE_LOG_LEVEL MinimumLogLevel() const
   {
      return m_logging.minimum_level;
   }

   bool ConsoleLogging() const
   {
      return m_logging.console_enabled;
   }

   bool FileLogging() const
   {
      return m_logging.file_enabled;
   }

   string LogFileName() const
   {
      return m_logging.file_name;
   }
};

#endif
