#ifndef ILTE_LOG_RECORD_MQH
#define ILTE_LOG_RECORD_MQH

#include "LogLevel.mqh"

struct SILTELogRecord
{
   datetime timestamp;
   ENUM_ILTE_LOG_LEVEL level;
   string module;
   string message;
   string symbol;
   ENUM_TIMEFRAMES timeframe;

   void Reset()
   {
      timestamp = 0;
      level = ILTE_LOG_INFO;
      module = "";
      message = "";
      symbol = "";
      timeframe = PERIOD_CURRENT;
   }
};

#endif
