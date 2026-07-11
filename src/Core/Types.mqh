#ifndef ILTE_TYPES_MQH
#define ILTE_TYPES_MQH

enum ENUM_ILTE_TREND
{
   ILTE_TREND_UNDEFINED = 0,
   ILTE_TREND_BULLISH   = 1,
   ILTE_TREND_BEARISH   = -1,
   ILTE_TREND_RANGE     = 2
};

enum ENUM_ILTE_DIRECTION
{
   ILTE_DIRECTION_NONE = 0,
   ILTE_DIRECTION_BUY  = 1,
   ILTE_DIRECTION_SELL = -1
};

enum ENUM_ILTE_SIGNAL
{
   ILTE_SIGNAL_NONE = 0,
   ILTE_SIGNAL_BUY  = 1,
   ILTE_SIGNAL_SELL = -1
};

enum ENUM_ILTE_SESSION
{
   ILTE_SESSION_NONE = 0,
   ILTE_SESSION_ASIA,
   ILTE_SESSION_LONDON,
   ILTE_SESSION_NEW_YORK,
   ILTE_SESSION_OVERLAP
};

enum ENUM_ILTE_ENGINE_STATE
{
   ILTE_ENGINE_CREATED = 0,
   ILTE_ENGINE_INITIALIZING,
   ILTE_ENGINE_READY,
   ILTE_ENGINE_RUNNING,
   ILTE_ENGINE_STOPPING,
   ILTE_ENGINE_STOPPED,
   ILTE_ENGINE_ERROR
};

struct SILTESignal
{
   ENUM_ILTE_SIGNAL direction;
   string           symbol;
   ENUM_TIMEFRAMES  timeframe;
   datetime         timestamp;
   double           entry_price;
   double           stop_loss;
   double           take_profit;
   double           score;
   string           reason;

   void Reset()
   {
      direction   = ILTE_SIGNAL_NONE;
      symbol      = "";
      timeframe   = PERIOD_CURRENT;
      timestamp   = 0;
      entry_price = 0.0;
      stop_loss   = 0.0;
      take_profit = 0.0;
      score       = 0.0;
      reason      = "";
   }
};

#endif
