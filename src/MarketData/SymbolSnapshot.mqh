#ifndef ILTE_SYMBOL_SNAPSHOT_MQH
#define ILTE_SYMBOL_SNAPSHOT_MQH

#include "MarketDataTypes.mqh"

class CSymbolSnapshot
{
private:
   SILTESymbolSnapshot m_data;

   bool Validate()
   {
      if(m_data.symbol == "")
         return false;

      if(m_data.digits < 0)
         return false;

      if(m_data.point <= 0.0)
         return false;

      if(m_data.tick_size <= 0.0)
         return false;

      if(m_data.bid <= 0.0)
         return false;

      if(m_data.ask <= 0.0)
         return false;

      if(m_data.ask < m_data.bid)
         return false;

      if(m_data.volume_min <= 0.0)
         return false;

      if(m_data.volume_max < m_data.volume_min)
         return false;

      if(m_data.volume_step <= 0.0)
         return false;

      return true;
   }

public:
   CSymbolSnapshot()
   {
      m_data.Reset();
   }

   bool Capture(const string symbol)
   {
      m_data.Reset();

      if(symbol == "")
         return false;

      m_data.symbol      = symbol;
      m_data.captured_at = TimeCurrent();

      m_data.selected =
         (bool)SymbolInfoInteger(
            symbol,
            SYMBOL_SELECT
         );

      if(!m_data.selected)
      {
         if(!SymbolSelect(symbol, true))
            return false;

         m_data.selected = true;
      }

      m_data.synchronized =
         (bool)SymbolIsSynchronized(symbol);

      m_data.digits =
         (int)SymbolInfoInteger(
            symbol,
            SYMBOL_DIGITS
         );

      m_data.point =
         SymbolInfoDouble(
            symbol,
            SYMBOL_POINT
         );

      m_data.tick_size =
         SymbolInfoDouble(
            symbol,
            SYMBOL_TRADE_TICK_SIZE
         );

      m_data.tick_value =
         SymbolInfoDouble(
            symbol,
            SYMBOL_TRADE_TICK_VALUE
         );

      MqlTick tick;

      ZeroMemory(tick);

      if(!SymbolInfoTick(symbol, tick))
         return false;

      m_data.bid  = tick.bid;
      m_data.ask  = tick.ask;
      m_data.last = tick.last;

      m_data.volume_min =
         SymbolInfoDouble(
            symbol,
            SYMBOL_VOLUME_MIN
         );

      m_data.volume_max =
         SymbolInfoDouble(
            symbol,
            SYMBOL_VOLUME_MAX
         );

      m_data.volume_step =
         SymbolInfoDouble(
            symbol,
            SYMBOL_VOLUME_STEP
         );

      m_data.stops_level =
         SymbolInfoInteger(
            symbol,
            SYMBOL_TRADE_STOPS_LEVEL
         );

      m_data.freeze_level =
         SymbolInfoInteger(
            symbol,
            SYMBOL_TRADE_FREEZE_LEVEL
         );

      m_data.valid = Validate();

      return m_data.valid;
   }

   bool IsValid() const
   {
      return m_data.valid;
   }

   string Symbol() const
   {
      return m_data.symbol;
   }

   datetime CapturedAt() const
   {
      return m_data.captured_at;
   }

   int Digits() const
   {
      return m_data.digits;
   }

   double Point() const
   {
      return m_data.point;
   }

   double TickSize() const
   {
      return m_data.tick_size;
   }

   double TickValue() const
   {
      return m_data.tick_value;
   }

   double Bid() const
   {
      return m_data.bid;
   }

   double Ask() const
   {
      return m_data.ask;
   }

   double Last() const
   {
      return m_data.last;
   }

   double SpreadPrice() const
   {
      if(!m_data.valid)
         return 0.0;

      return m_data.ask - m_data.bid;
   }

   double SpreadPoints() const
   {
      if(
         !m_data.valid ||
         m_data.point <= 0.0
      )
      {
         return 0.0;
      }

      return SpreadPrice() / m_data.point;
   }

   double VolumeMinimum() const
   {
      return m_data.volume_min;
   }

   double VolumeMaximum() const
   {
      return m_data.volume_max;
   }

   double VolumeStep() const
   {
      return m_data.volume_step;
   }

   long StopsLevel() const
   {
      return m_data.stops_level;
   }

   long FreezeLevel() const
   {
      return m_data.freeze_level;
   }

   bool IsSelected() const
   {
      return m_data.selected;
   }

   bool IsSynchronized() const
   {
      return m_data.synchronized;
   }

   SILTESymbolSnapshot Data() const
   {
      return m_data;
   }
};

#endif
