#ifndef ILTE_ENGINE_MQH
#define ILTE_ENGINE_MQH

#include "Types.mqh"

class CEngine
{
private:
   ENUM_ILTE_ENGINE_STATE m_state;
   datetime               m_last_bar_time;
   ulong                  m_tick_count;

public:
   CEngine()
   {
      m_state         = ILTE_ENGINE_CREATED;
      m_last_bar_time = 0;
      m_tick_count     = 0;
   }

   bool Initialize()
   {
      m_state = ILTE_ENGINE_INITIALIZING;

      if(_Symbol == "")
      {
         m_state = ILTE_ENGINE_ERROR;
         return false;
      }

      m_last_bar_time = iTime(_Symbol, _Period, 0);
      m_tick_count     = 0;
      m_state          = ILTE_ENGINE_READY;

      return true;
   }

   void Update(const bool process_new_bar_only)
   {
      if(m_state != ILTE_ENGINE_READY &&
         m_state != ILTE_ENGINE_RUNNING)
      {
         return;
      }

      m_state = ILTE_ENGINE_RUNNING;
      m_tick_count++;

      if(process_new_bar_only && !IsNewBar())
         return;

      ProcessMarketCycle();
   }

   void Shutdown()
   {
      m_state = ILTE_ENGINE_STOPPING;

      // Future modules release indicator handles and resources here.

      m_state = ILTE_ENGINE_STOPPED;
   }

   ENUM_ILTE_ENGINE_STATE State() const
   {
      return m_state;
   }

   ulong TickCount() const
   {
      return m_tick_count;
   }

private:
   bool IsNewBar()
   {
      datetime current_bar_time = iTime(_Symbol, _Period, 0);

      if(current_bar_time <= 0)
         return false;

      if(current_bar_time == m_last_bar_time)
         return false;

      m_last_bar_time = current_bar_time;
      return true;
   }

   void ProcessMarketCycle()
   {
      // Strategy pipeline will be connected incrementally:
      //
      // Market Data
      // -> Structure
      // -> Liquidity
      // -> Institutional Concepts
      // -> Signal
      // -> Risk
      // -> Execution
      // -> Position Management
   }
};

#endif
