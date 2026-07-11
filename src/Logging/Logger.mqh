#ifndef ILTE_LOGGER_MQH
#define ILTE_LOGGER_MQH

#include "FileLogger.mqh"

class CLogger
{
private:
   CFileLogger m_file_logger;
   ENUM_ILTE_LOG_LEVEL m_minimum_level;
   bool m_console_enabled;
   bool m_file_enabled;
   bool m_initialized;

public:
   CLogger()
   {
      m_minimum_level = ILTE_LOG_INFO;
      m_console_enabled = true;
      m_file_enabled = false;
      m_initialized = false;
   }

   bool Initialize(
      const ENUM_ILTE_LOG_LEVEL minimum_level,
      const bool console_enabled,
      const bool file_enabled,
      const string file_name
   )
   {
      m_minimum_level = minimum_level;
      m_console_enabled = console_enabled;
      m_file_enabled = file_enabled;

      if(!m_file_logger.Initialize(file_enabled,file_name))
         return false;

      m_initialized = true;

      Info("LOGGER","Logging subsystem initialized.");

      return true;
   }

   void Debug(const string module,const string message)
   {
      Log(ILTE_LOG_DEBUG,module,message);
   }

   void Info(const string module,const string message)
   {
      Log(ILTE_LOG_INFO,module,message);
   }

   void Warning(const string module,const string message)
   {
      Log(ILTE_LOG_WARNING,module,message);
   }

   void Error(const string module,const string message)
   {
      Log(ILTE_LOG_ERROR,module,message);
   }

   void Critical(const string module,const string message)
   {
      Log(ILTE_LOG_CRITICAL,module,message);
   }

   void Shutdown()
   {
      if(!m_initialized)
         return;

      Info("LOGGER","Logging subsystem shutting down.");

      m_file_logger.Shutdown();
      m_initialized = false;
   }

private:
   void Log(
      const ENUM_ILTE_LOG_LEVEL level,
      const string module,
      const string message
   )
   {
      if(!m_initialized)
         return;

      if(level < m_minimum_level)
         return;

      SILTELogRecord record;
      record.Reset();

      record.timestamp = TimeCurrent();
      record.level = level;
      record.module = module;
      record.message = message;
      record.symbol = _Symbol;
      record.timeframe = _Period;

      if(m_console_enabled)
      {
         Print(
            "[ILTE][",
            LogLevelToString(level),
            "][",
            module,
            "] ",
            message
         );
      }

      if(m_file_enabled)
         m_file_logger.Write(record);
   }
};

#endif
