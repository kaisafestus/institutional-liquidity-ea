#ifndef ILTE_TIME_UTILS_MQH
#define ILTE_TIME_UTILS_MQH

class CTimeUtils
{
private:
   static bool Extract(
      const datetime value,
      MqlDateTime &parts
   )
   {
      return TimeToStruct(
         value,
         parts
      );
   }

public:
   static int Year(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return 0;

      return parts.year;
   }

   static int Month(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return 0;

      return parts.mon;
   }

   static int Day(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return 0;

      return parts.day;
   }

   static int DayOfWeek(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return -1;

      return parts.day_of_week;
   }

   static int Hour(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return -1;

      return parts.hour;
   }

   static int Minute(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return -1;

      return parts.min;
   }

   static int Second(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return -1;

      return parts.sec;
   }

   static int MinutesOfDay(const datetime value)
   {
      const int hour = Hour(value);
      const int minute = Minute(value);

      if(hour < 0 || minute < 0)
         return -1;

      return hour * 60 + minute;
   }

   static datetime StartOfDay(const datetime value)
   {
      MqlDateTime parts;

      if(!Extract(value, parts))
         return 0;

      parts.hour = 0;
      parts.min  = 0;
      parts.sec  = 0;

      return StructToTime(parts);
   }

   static bool IsSameDay(
      const datetime first,
      const datetime second
   )
   {
      return (
         StartOfDay(first) ==
         StartOfDay(second)
      );
   }

   static bool IsNewDay(
      const datetime previous,
      const datetime current
   )
   {
      if(previous <= 0 || current <= 0)
         return false;

      return !IsSameDay(
         previous,
         current
      );
   }

   static bool IsWeekend(const datetime value)
   {
      const int day = DayOfWeek(value);

      return (
         day == 0 ||
         day == 6
      );
   }

   static bool IsWithinMinuteRange(
      const datetime value,
      const int start_minute,
      const int end_minute
   )
   {
      if(
         start_minute < 0 ||
         start_minute > 1439 ||
         end_minute < 0 ||
         end_minute > 1439
      )
      {
         return false;
      }

      const int current =
         MinutesOfDay(value);

      if(current < 0)
         return false;

      if(start_minute <= end_minute)
      {
         return (
            current >= start_minute &&
            current <= end_minute
         );
      }

      return (
         current >= start_minute ||
         current <= end_minute
      );
   }

   static bool IsWithinHourRange(
      const datetime value,
      const int start_hour,
      const int end_hour
   )
   {
      if(
         start_hour < 0 ||
         start_hour > 23 ||
         end_hour < 0 ||
         end_hour > 23
      )
      {
         return false;
      }

      return IsWithinMinuteRange(
         value,
         start_hour * 60,
         end_hour * 60 + 59
      );
   }
};

#endif
