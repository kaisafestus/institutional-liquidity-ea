#ifndef ILTE_FILE_LOGGER_MQH
#define ILTE_FILE_LOGGER_MQH

#include "LogRecord.mqh"

class CFileLogger
{
private:
   string m_file_name;
   bool m_enabled;
   bool m_initialized;

public:
   CFileLogger()
   {
      m_file_name = "";
      m_enabled = false;
      m_initialized = false;
   }

   bool Initialize(const bool enabled,const string file_name)
   {
      m_enabled = enabled;
      m_file_name = file_name;

      if(!m_enabled)
      {
         m_initialized = true;
         return true;
      }

      if(m_file_name == "")
         return false;

      ResetLastError();

      int handle = FileOpen(
         m_file_name,
         FILE_READ|FILE_WRITE|FILE_CSV|FILE_ANSI|FILE_SHARE_READ,
         ','
      );

      if(handle == INVALID_HANDLE)
      {
         Print("[FILE_LOGGER][ERROR] FileOpen failed: ",GetLastError());
         return false;
      }

      if(FileSize(handle) == 0)
      {
         FileWrite(
            handle,
            "Timestamp",
            "Level",
            "Module",
            "Symbol",
            "Timeframe",
            "Message"
         );
      }

      FileFlush(handle);
      FileClose(handle);

      m_initialized = true;

      return true;
   }

   bool Write(const SILTELogRecord &record)
   {
      if(!m_enabled)
         return true;

      if(!m_initialized)
         return false;

      ResetLastError();

      int handle = FileOpen(
         m_file_name,
         FILE_READ|FILE_WRITE|FILE_CSV|FILE_ANSI|FILE_SHARE_READ,
         ','
      );

      if(handle == INVALID_HANDLE)
      {
         Print("[FILE_LOGGER][ERROR] FileOpen failed: ",GetLastError());
         return false;
      }

      FileSeek(handle,0,SEEK_END);

      FileWrite(
         handle,
         TimeToString(record.timestamp,TIME_DATE|TIME_SECONDS),
         LogLevelToString(record.level),
         record.module,
         record.symbol,
         EnumToString(record.timeframe),
         record.message
      );

      FileFlush(handle);
      FileClose(handle);

      return true;
   }

   void Shutdown()
   {
      m_initialized = false;
   }
};

#endif
