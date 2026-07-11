#ifndef ILTE_MARKET_DATA_TYPES_MQH
#define ILTE_MARKET_DATA_TYPES_MQH

enum ENUM_ILTE_MARKET_DATA_STATUS
{
   ILTE_MARKET_DATA_UNINITIALIZED = 0,
   ILTE_MARKET_DATA_READY         = 1,
   ILTE_MARKET_DATA_STALE         = 2,
   ILTE_MARKET_DATA_ERROR         = 3
};

enum ENUM_ILTE_CANDLE_DIRECTION
{
   ILTE_CANDLE_BEARISH = -1,
   ILTE_CANDLE_NEUTRAL = 0,
   ILTE_CANDLE_BULLISH = 1
};

struct SILTESymbolSnapshot
{
   string   symbol;
   datetime captured_at;

   int      digits;
   double   point;
   double   tick_size;
   double   tick_value;

   double   bid;
   double   ask;
   double   last;

   double   volume_min;
   double   volume_max;
   double   volume_step;

   long     stops_level;
   long     freeze_level;

   bool     selected;
   bool     synchronized;
   bool     valid;

   void Reset()
   {
      symbol        = "";
      captured_at   = 0;

      digits         = 0;
      point          = 0.0;
      tick_size      = 0.0;
      tick_value     = 0.0;

      bid            = 0.0;
      ask            = 0.0;
      last           = 0.0;

      volume_min     = 0.0;
      volume_max     = 0.0;
      volume_step    = 0.0;

      stops_level    = 0;
      freeze_level   = 0;

      selected       = false;
      synchronized   = false;
      valid          = false;
   }
};

struct SILTECandleSnapshot
{
   datetime time;

   double open;
   double high;
   double low;
   double close;

   long   tick_volume;
   long   real_volume;
   int    spread;

   ENUM_ILTE_CANDLE_DIRECTION direction;

   void Reset()
   {
      time         = 0;

      open         = 0.0;
      high         = 0.0;
      low          = 0.0;
      close        = 0.0;

      tick_volume  = 0;
      real_volume  = 0;
      spread       = 0;

      direction    = ILTE_CANDLE_NEUTRAL;
   }
};

struct SILTECandleSeriesMetadata
{
   string          symbol;
   ENUM_TIMEFRAMES timeframe;

   int             requested_count;
   int             loaded_count;

   datetime        oldest_bar_time;
   datetime        newest_bar_time;
   datetime        loaded_at;

   bool            series_mode;
   bool            valid;

   void Reset()
   {
      symbol          = "";
      timeframe       = PERIOD_CURRENT;

      requested_count = 0;
      loaded_count    = 0;

      oldest_bar_time = 0;
      newest_bar_time = 0;
      loaded_at       = 0;

      series_mode     = true;
      valid           = false;
   }
};

#endif
