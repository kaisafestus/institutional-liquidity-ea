#ifndef ILTE_APPLICATION_MQH
#define ILTE_APPLICATION_MQH

#include "Version.mqh"
#include "Engine.mqh"
#include "../Config/Inputs.mqh"

class CApplication
{
private:
   CEngine m_engine;
   bool    m_initialized;

public:
   CApplication()
   {
      m_initialized = false;
   }

   int Initialize()
   {
      Print("==================================================");
      Print(ILTEProductVersion());
      Print("Starting application...");
      Print("Symbol: ", _Symbol);
      Print("Timeframe: ", EnumToString(_Period));
      Print("==================================================");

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

      if(!m_engine.Initialize())
      {
         Print("[APPLICATION][ERROR] Engine initialization failed.");
         return INIT_FAILED;
      }

      m_initialized = true;

      Print("[APPLICATION] Initialization successful.");
      Print("[APPLICATION] Engine is ready.");

      return INIT_SUCCEEDED;
   }

   void Run()
   {
      if(!m_initialized)
         return;

      m_engine.Update(InpProcessNewBarOnly);
   }

   void Shutdown(const int reason)
   {
      if(m_initialized)
         m_engine.Shutdown();

      m_initialized = false;

      Print("[APPLICATION] Shutdown.");
      Print("[APPLICATION] Reason code: ", reason);
      Print("[APPLICATION] Processed ticks: ", m_engine.TickCount());
   }

private:
   bool ValidateInputs()
   {
      if(InpMagicNumber <= 0)
      {
         Print("[CONFIG][ERROR] Magic number must be greater than zero.");
         return false;
      }

      if(InpRiskPercent <= 0.0 || InpRiskPercent > 100.0)
      {
         Print("[CONFIG][ERROR] Risk percent must be > 0 and <= 100.");
         return false;
      }

      if(InpRewardRisk <= 0.0)
      {
         Print("[CONFIG][ERROR] Reward/Risk must be greater than zero.");
         return false;
      }

      return true;
   }
};

#endif
