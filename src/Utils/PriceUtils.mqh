#ifndef ILTE_PRICE_UTILS_MQH
#define ILTE_PRICE_UTILS_MQH

#include "MathUtils.mqh"
#include "SymbolUtils.mqh"

class CPriceUtils
{
public:
   static double Normalize(
      const string symbol,
      const double price
   )
   {
      const int digits =
         CSymbolUtils::Digits(symbol);

      return NormalizeDouble(
         price,
         digits
      );
   }

   static double NormalizeToTickSize(
      const string symbol,
      const double price
   )
   {
      const double tick_size =
         CSymbolUtils::TickSize(symbol);

      if(tick_size <= 0.0)
         return Normalize(symbol, price);

      const double normalized =
         MathRound(price / tick_size) *
         tick_size;

      return Normalize(
         symbol,
         normalized
      );
   }

   static double PointsToPrice(
      const string symbol,
      const double points
   )
   {
      return (
         points *
         CSymbolUtils::Point(symbol)
      );
   }

   static double PriceToPoints(
      const string symbol,
      const double price_distance
   )
   {
      const double point =
         CSymbolUtils::Point(symbol);

      return CMathUtils::SafeDivide(
         price_distance,
         point,
         0.0
      );
   }

   static double Distance(
      const double first_price,
      const double second_price
   )
   {
      return MathAbs(
         first_price -
         second_price
      );
   }

   static double DistancePoints(
      const string symbol,
      const double first_price,
      const double second_price
   )
   {
      return PriceToPoints(
         symbol,
         Distance(
            first_price,
            second_price
         )
      );
   }

   static double AddPoints(
      const string symbol,
      const double price,
      const double points
   )
   {
      return NormalizeToTickSize(
         symbol,
         price +
         PointsToPrice(
            symbol,
            points
         )
      );
   }

   static double SubtractPoints(
      const string symbol,
      const double price,
      const double points
   )
   {
      return NormalizeToTickSize(
         symbol,
         price -
         PointsToPrice(
            symbol,
            points
         )
      );
   }

   static double Midpoint(
      const string symbol,
      const double first_price,
      const double second_price
   )
   {
      return NormalizeToTickSize(
         symbol,
         CMathUtils::Midpoint(
            first_price,
            second_price
         )
      );
   }

   static bool IsAbove(
      const double price,
      const double reference_price
   )
   {
      return CMathUtils::IsGreater(
         price,
         reference_price
      );
   }

   static bool IsBelow(
      const double price,
      const double reference_price
   )
   {
      return CMathUtils::IsLess(
         price,
         reference_price
      );
   }

   static bool IsAtPrice(
      const string symbol,
      const double first_price,
      const double second_price
   )
   {
      const double tolerance =
         CSymbolUtils::TickSize(symbol) /
         2.0;

      return CMathUtils::IsNearlyEqual(
         first_price,
         second_price,
         tolerance
      );
   }
};

#endif
