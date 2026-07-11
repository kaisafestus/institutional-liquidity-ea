#ifndef ILTE_CANDLE_SERIES_MQH
#define ILTE_CANDLE_SERIES_MQH

#include "MarketDataTypes.mqh"
#include "../Utils/CandleUtils.mqh"

class CCandleSeries
{
private:
   MqlRates                  m_rates[];
   SILTECandleSeriesMetadata m_metadata;

   ENUM_ILTE_CANDLE_DIRECTION ResolveDirection(
      const MqlRates &candle
   ) const
   {
      if(candle.close > candle.open)
         return ILTE_CANDLE_BULLISH;

      if(candle.close < candle.open)
         return ILTE_CANDLE_BEARISH;

      return ILTE_CANDLE_NEUTRAL;
   }

   bool ValidateLoadedSeries()
   {
      const int count = ArraySize(m_rates);

      if(count <= 0)
         return false;

      for(int index = 0; index < count; index++)
      {
         if(
            m_rates[index].time <= 0 ||
            m_rates[index].open <= 0.0 ||
            m_rates[index].high <= 0.0 ||
            m_rates[index].low <= 0.0 ||
            m_rates[index].close <= 0.0
         )
         {
            return false;
         }

         if(m_rates[index].high < m_rates[index].low)
            return false;

         if(
            m_rates[index].open > m_rates[index].high ||
            m_rates[index].open < m_rates[index].low
         )
         {
            return false;
         }

         if(
            m_rates[index].close > m_rates[index].high ||
            m_rates[index].close < m_rates[index].low
         )
         {
            return false;
         }
      }

      return true;
   }

public:
   CCandleSeries()
   {
      ArraySetAsSeries(m_rates, true);
      m_metadata.Reset();
   }

   void Clear()
   {
      ArrayFree(m_rates);
      ArraySetAsSeries(m_rates, true);
      m_metadata.Reset();
   }

   bool Load(
      const string symbol,
      const ENUM_TIMEFRAMES timeframe,
      const int requested_count
   )
   {
      Clear();

      if(symbol == "")
         return false;

      if(requested_count <= 0)
         return false;

      m_metadata.symbol          = symbol;
      m_metadata.timeframe       = timeframe;
      m_metadata.requested_count = requested_count;
      m_metadata.series_mode     = true;

      ArraySetAsSeries(m_rates, true);

      ResetLastError();

      const int copied =
         CopyRates(
            symbol,
            timeframe,
            0,
            requested_count,
            m_rates
         );

      if(copied <= 0)
         return false;

      m_metadata.loaded_count = copied;
      m_metadata.loaded_at    = TimeCurrent();

      m_metadata.newest_bar_time =
         m_rates[0].time;

      m_metadata.oldest_bar_time =
         m_rates[copied - 1].time;

      m_metadata.valid =
         ValidateLoadedSeries();

      return m_metadata.valid;
   }

   bool Refresh()
   {
      if(
         m_metadata.symbol == "" ||
         m_metadata.requested_count <= 0
      )
      {
         return false;
      }

      const string symbol =
         m_metadata.symbol;

      const ENUM_TIMEFRAMES timeframe =
         m_metadata.timeframe;

      const int requested_count =
         m_metadata.requested_count;

      return Load(
         symbol,
         timeframe,
         requested_count
      );
   }

   bool IsValid() const
   {
      return m_metadata.valid;
   }

   int Count() const
   {
      return ArraySize(m_rates);
   }

   bool HasIndex(const int index) const
   {
      return (
         index >= 0 &&
         index < ArraySize(m_rates)
      );
   }

   bool Get(
      const int index,
      MqlRates &candle
   ) const
   {
      if(!HasIndex(index))
         return false;

      candle = m_rates[index];

      return true;
   }

   bool GetSnapshot(
      const int index,
      SILTECandleSnapshot &snapshot
   ) const
   {
      snapshot.Reset();

      if(!HasIndex(index))
         return false;

      const MqlRates candle =
         m_rates[index];

      snapshot.time        = candle.time;
      snapshot.open        = candle.open;
      snapshot.high        = candle.high;
      snapshot.low         = candle.low;
      snapshot.close       = candle.close;
      snapshot.tick_volume = candle.tick_volume;
      snapshot.real_volume = candle.real_volume;
      snapshot.spread      = candle.spread;
      snapshot.direction   = ResolveDirection(candle);

      return true;
   }

   bool Current(MqlRates &candle) const
   {
      return Get(0, candle);
   }

   bool LastClosed(MqlRates &candle) const
   {
      return Get(1, candle);
   }

   datetime CurrentBarTime() const
   {
      if(!HasIndex(0))
         return 0;

      return m_rates[0].time;
   }

   datetime LastClosedBarTime() const
   {
      if(!HasIndex(1))
         return 0;

      return m_rates[1].time;
   }

   bool IsNewBar(const datetime previous_bar_time) const
   {
      const datetime current_bar_time =
         CurrentBarTime();

      if(
         previous_bar_time <= 0 ||
         current_bar_time <= 0
      )
      {
         return false;
      }

      return (
         current_bar_time >
         previous_bar_time
      );
   }

   double HighestHigh(
      const int start_index,
      const int count
   ) const
   {
      if(
         start_index < 0 ||
         count <= 0 ||
         !HasIndex(start_index)
      )
      {
         return 0.0;
      }

      const int end_index =
         MathMin(
            start_index + count,
            ArraySize(m_rates)
         );

      double highest =
         m_rates[start_index].high;

      for(
         int index = start_index + 1;
         index < end_index;
         index++
      )
      {
         if(m_rates[index].high > highest)
            highest = m_rates[index].high;
      }

      return highest;
   }

   double LowestLow(
      const int start_index,
      const int count
   ) const
   {
      if(
         start_index < 0 ||
         count <= 0 ||
         !HasIndex(start_index)
      )
      {
         return 0.0;
      }

      const int end_index =
         MathMin(
            start_index + count,
            ArraySize(m_rates)
         );

      double lowest =
         m_rates[start_index].low;

      for(
         int index = start_index + 1;
         index < end_index;
         index++
      )
      {
         if(m_rates[index].low < lowest)
            lowest = m_rates[index].low;
      }

      return lowest;
   }

   string Symbol() const
   {
      return m_metadata.symbol;
   }

   ENUM_TIMEFRAMES Timeframe() const
   {
      return m_metadata.timeframe;
   }

   SILTECandleSeriesMetadata Metadata() const
   {
      return m_metadata;
   }
};

#endif
