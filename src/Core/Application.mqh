#ifndef ILTE_APPLICATION_MQH
#define ILTE_APPLICATION_MQH

#include "Version.mqh"
#include "Engine.mqh"

#include "../Config/Config.mqh"
#include "../Config/ConfigValidator.mqh"
#include "../Config/EnvironmentValidator.mqh"

#include "../Logging/Logger.mqh"

class CApplication
{
private:
   CEngine                 m_engine;
   CLogger                 m_logger;
   CConfig                 m_config;
   CConfigValidator        m_config_validator;
   CEnvironmentValidator   m_environment_validator;

   SILTEEnvironmentState   m_environment;

   bool m_initialized;

public:
   CApplication()
   {
      m_initialized = false;
   }

   int Initialize()
   {
      string error_message = "";

      // ---------------------------------------------------------
      // Stage 1: Load immutable MT5 inputs into runtime config
      // ---------------------------------------------------------

      m_config.Load();

      // ---------------------------------------------------------
      // Stage 2: Validate configuration before logger startup
      // ---------------------------------------------------------

      if(!m_config_validator.Validate(
         m_config,
         error_message
      ))
      {
         Print(
            "[CONFIG][CRITICAL] ",
            error_message
         );

         return INIT_PARAMETERS_INCORRECT;
      }

      if(!m_config.EAEnabled())
      {
         Print(
            "[APPLICATION][ERROR] ",
            "EA disabled by runtime configuration."
         );

         return INIT_FAILED;
      }

      // ---------------------------------------------------------
      // Stage 3: Start logging subsystem
      // ---------------------------------------------------------

      if(!m_logger.Initialize(
         m_config.MinimumLogLevel(),
         m_config.ConsoleLogging(),
         m_config.FileLogging(),
         m_config.LogFileName()
      ))
      {
         Print(
            "[APPLICATION][CRITICAL] ",
            "Logger initialization failed."
         );

         return INIT_FAILED;
      }

      LogApplicationHeader();

      // ---------------------------------------------------------
      // Stage 4: Inspect terminal/account/symbol environment
      // ---------------------------------------------------------

      m_environment_validator.Inspect(
         m_environment
      );

      LogEnvironmentState();

      if(!m_environment_validator.Validate(
         m_environment,
         error_message
      ))
      {
         m_logger.Critical(
            "ENVIRONMENT",
            error_message
         );

         m_logger.Shutdown();

         return INIT_FAILED;
      }

      if(
         !m_environment_validator.TradingAvailable(
            m_environment
         )
      )
      {
         m_logger.Warning(
            "ENVIRONMENT",
            "Trading is not fully available. "
            "Signal processing may continue, "
            "but execution must remain blocked."
         );
      }
      else
      {
         m_logger.Info(
            "ENVIRONMENT",
            "Automated trading capability is available."
         );
      }

      // ---------------------------------------------------------
      // Stage 5: Initialize engine
      // ---------------------------------------------------------

      if(!m_engine.Initialize())
      {
         m_logger.Critical(
            "APPLICATION",
            "Engine initialization failed."
         );

         m_logger.Shutdown();

         return INIT_FAILED;
      }

      m_initialized = true;

      m_logger.Info(
         "ENGINE",
         "Core engine initialized."
      );

      m_logger.Info(
         "APPLICATION",
         "Application initialization complete."
      );

      return INIT_SUCCEEDED;
   }

   void Run()
   {
      if(!m_initialized)
         return;

      m_engine.Update(
         m_config.ProcessNewBarOnly()
      );
   }

   void Shutdown(const int reason)
   {
      if(!m_initialized)
         return;

      m_logger.Info(
         "APPLICATION",
         "Application shutdown requested."
      );

      m_logger.Info(
         "APPLICATION",
         "Deinitialization reason: " +
         IntegerToString(reason)
      );

      m_engine.Shutdown();

      m_logger.Info(
         "ENGINE",
         "Engine stopped."
      );

      m_logger.Info(
         "ENGINE",
         "Processed ticks: " +
         IntegerToString(
            (long)m_engine.TickCount()
         )
      );

      m_initialized = false;

      m_logger.Info(
         "APPLICATION",
         "Application shutdown complete."
      );

      m_logger.Shutdown();
   }

private:
   void LogApplicationHeader()
   {
      m_logger.Info(
         "APPLICATION",
         "=================================================="
      );

      m_logger.Info(
         "APPLICATION",
         ILTEProductVersion()
      );

      m_logger.Info(
         "APPLICATION",
         "Application initialization started."
      );

      m_logger.Info(
         "APPLICATION",
         "Symbol: " + _Symbol
      );

      m_logger.Info(
         "APPLICATION",
         "Timeframe: " + EnumToString(_Period)
      );

      m_logger.Debug(
         "CONFIG",
         "Magic number: " +
         IntegerToString(
            m_config.MagicNumber()
         )
      );

      m_logger.Debug(
         "CONFIG",
         "Risk percent: " +
         DoubleToString(
            m_config.RiskPercent(),
            2
         ) +
         "%"
      );

      m_logger.Debug(
         "CONFIG",
         "Reward/Risk: 1:" +
         DoubleToString(
            m_config.RewardRisk(),
            2
         )
      );

      m_logger.Debug(
         "CONFIG",
         "Process new bar only: " +
         BoolToText(
            m_config.ProcessNewBarOnly()
         )
      );

      m_logger.Debug(
         "CONFIG",
         "Debug mode: " +
         BoolToText(
            m_config.DebugMode()
         )
      );
   }

   void LogEnvironmentState()
   {
      m_logger.Info(
         "ENVIRONMENT",
         "Terminal build: " +
         IntegerToString(
            m_environment.terminal_build
         )
      );

      m_logger.Info(
         "ENVIRONMENT",
         "Account leverage: 1:" +
         IntegerToString(
            m_environment.account_leverage
         )
      );

      m_logger.Debug(
         "ENVIRONMENT",
         "Terminal connected: " +
         BoolToText(
            m_environment.terminal_connected
         )
      );

      m_logger.Debug(
         "ENVIRONMENT",
         "Terminal trade allowed: " +
         BoolToText(
            m_environment.terminal_trade_allowed
         )
      );

      m_logger.Debug(
         "ENVIRONMENT",
         "Account trade allowed: " +
         BoolToText(
            m_environment.account_trade_allowed
         )
      );

      m_logger.Debug(
         "ENVIRONMENT",
         "Expert trade allowed: " +
         BoolToText(
            m_environment.expert_trade_allowed
         )
      );

      m_logger.Debug(
         "ENVIRONMENT",
         "Symbol selected: " +
         BoolToText(
            m_environment.symbol_selected
         )
      );

      m_logger.Debug(
         "ENVIRONMENT",
         "Symbol synchronized: " +
         BoolToText(
            m_environment.symbol_synchronized
         )
      );
   }

   string BoolToText(const bool value)
   {
      if(value)
         return "true";

      return "false";
   }
};

#endif
