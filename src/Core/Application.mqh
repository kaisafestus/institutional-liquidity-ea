#ifndef ILTE_APPLICATION_MQH
#define ILTE_APPLICATION_MQH

#include "Version.mqh"
#include "Engine.mqh"
#include "../Config/Inputs.mqh"
#include "../Logging/Logger.mqh"

class CApplication
{
private:
   CEngine m_engine;
   CLogger m_logger;

   bool m_initialized;

public:
   CApplication()
   {
      m_initialized = false;
   }

   int Initialize()
   {
      if(!ValidateInputs())
      {
         Print("[APPLICATION][ERROR] Input validation failed.");

         return INIT_PARAMETERS_INCORRECT;
      }

      if(!InpEnableEA)
      {
         Print("[APPLICATION][ERROR] EA disabled by configuration.");

         return INIT_FAILED;
      }

      if(!m_logger.Initialize(
         InpMinimumLogLevel,
         InpConsoleLogging,
         InpFileLogging,
         InpLogFileName
      ))
      {
         Print("[APPLICATION][ERROR] Logger initialization failed.");

         return INIT_FAILED;
      }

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
         "APPLICATION",
         "Magic number: " +
         IntegerToString(InpMagicNumber)
      );

      m_logger.Debug(
         "APPLICATION",
         "Configured risk: " +
         DoubleToString(InpRiskPercent, 2) +
         "%"
      );

      m_logger.Debug(
         "APPLICATION",
         "Configured reward/risk: 1:" +
         DoubleToString(InpRewardRisk, 2)
      );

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
         InpProcessNewBarOnly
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
   bool ValidateInputs()
   {
      if(InpMagicNumber <= 0)
      {
         Print(
            "[CONFIG][ERROR] Magic number must be greater than zero."
         );

         return false;
      }

      if(InpRiskPercent <= 0.0 ||
         InpRiskPercent > 100.0)
      {
         Print(
            "[CONFIG][ERROR] Risk percent must be > 0 and <= 100."
         );

         return false;
      }

      if(InpRewardRisk <= 0.0)
      {
         Print(
            "[CONFIG][ERROR] Reward/Risk must be greater than zero."
         );

         return false;
      }

      if(InpFileLogging &&
         InpLogFileName == "")
      {
         Print(
            "[CONFIG][ERROR] Log file name cannot be empty."
         );

         return false;
      }

      return true;
   }
};

#endif
