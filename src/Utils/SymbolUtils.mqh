#ifndef ILTE_SYMBOL_UTILS_MQH
#define ILTE_SYMBOL_UTILS_MQH

class CSymbolUtils
{
public:
   static int Digits(
      const string symbol
   )
   {
      return (int)SymbolInfoInteger(
         symbol,
         SYMBOL_DIGITS
      );
   }

   static double Point(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_POINT
      );
   }

   static double TickSize(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_TRADE_TICK_SIZE
      );
   }

   static double TickValue(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_TRADE_TICK_VALUE
      );
   }

   static double VolumeMinimum(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_VOLUME_MIN
      );
   }

   static double VolumeMaximum(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_VOLUME_MAX
      );
   }

   static double VolumeStep(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_VOLUME_STEP
      );
   }

   static long StopsLevel(
      const string symbol
   )
   {
      return SymbolInfoInteger(
         symbol,
         SYMBOL_TRADE_STOPS_LEVEL
      );
   }

   static long FreezeLevel(
      const string symbol
   )
   {
      return SymbolInfoInteger(
         symbol,
         SYMBOL_TRADE_FREEZE_LEVEL
      );
   }

   static double Bid(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_BID
      );
   }

   static double Ask(
      const string symbol
   )
   {
      return SymbolInfoDouble(
         symbol,
         SYMBOL_ASK
      );
   }

   static double SpreadPrice(
      const string symbol
   )
   {
      return Ask(symbol) - Bid(symbol);
   }

   static double SpreadPoints(
      const string symbol
   )
   {
      const double point = Point(symbol);

      if(point <= 0.0)
         return 0.0;

      return SpreadPrice(symbol) / point;
   }

   static bool IsSelected(
      const string symbol
   )
   {
      return (bool)SymbolInfoInteger(
         symbol,
         SYMBOL_SELECT
      );
   }

   static bool IsSynchronized(
      const string symbol
   )
   {
      return SymbolIsSynchronized(symbol);
   }
};

#endif
