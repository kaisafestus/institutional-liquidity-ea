#ifndef ILTE_LOG_LEVEL_MQH
#define ILTE_LOG_LEVEL_MQH

enum ENUM_ILTE_LOG_LEVEL
{
   ILTE_LOG_DEBUG = 0,
   ILTE_LOG_INFO,
   ILTE_LOG_WARNING,
   ILTE_LOG_ERROR,
   ILTE_LOG_CRITICAL
};

string LogLevelToString(const ENUM_ILTE_LOG_LEVEL level)
{
   switch(level)
   {
      case ILTE_LOG_DEBUG:    return "DEBUG";
      case ILTE_LOG_INFO:     return "INFO";
      case ILTE_LOG_WARNING:  return "WARNING";
      case ILTE_LOG_ERROR:    return "ERROR";
      case ILTE_LOG_CRITICAL: return "CRITICAL";
   }

   return "UNKNOWN";
}

#endif
