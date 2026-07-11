#ifndef ILTE_CANDLE_UTILS_MQH
#define ILTE_CANDLE_UTILS_MQH

#include "MathUtils.mqh"

class CCandleUtils
{
public:
   static double Range(const MqlRates &candle)
   {
      return MathMax(
         0.0,
         candle.high - candle.low
      );
   }

   static double Body(const MqlRates &candle)
   {
      return MathAbs(
         candle.close - candle.open
      );
   }

   static double BodyHigh(const MqlRates &candle)
   {
      return MathMax(
         candle.open,
         candle.close
      );
   }

   static double BodyLow(const MqlRates &candle)
   {
      return MathMin(
         candle.open,
         candle.close
      );
   }

   static double UpperWick(const MqlRates &candle)
   {
      return MathMax(
         0.0,
         candle.high - BodyHigh(candle)
      );
   }

   static double LowerWick(const MqlRates &candle)
   {
      return MathMax(
         0.0,
         BodyLow(candle) - candle.low
      );
   }

   static bool IsBullish(const MqlRates &candle)
   {
      return candle.close > candle.open;
   }

   static bool IsBearish(const MqlRates &candle)
   {
      return candle.close < candle.open;
   }

   static bool IsDoji(
      const MqlRates &candle,
      const double maximum_body_ratio = 0.10
   )
   {
      const double range = Range(candle);

      if(range <= DBL_EPSILON)
         return true;

      return (
         Body(candle) / range <=
         maximum_body_ratio
      );
   }

   static double Midpoint(const MqlRates &candle)
   {
      return CMathUtils::Midpoint(
         candle.high,
         candle.low
      );
   }

   static double BodyMidpoint(const MqlRates &candle)
   {
      return CMathUtils::Midpoint(
         candle.open,
         candle.close
      );
   }

   static double BodyRatio(const MqlRates &candle)
   {
      return CMathUtils::SafeDivide(
         Body(candle),
         Range(candle),
         0.0
      );
   }

   static double UpperWickRatio(const MqlRates &candle)
   {
      return CMathUtils::SafeDivide(
         UpperWick(candle),
         Range(candle),
         0.0
      );
   }

   static double LowerWickRatio(const MqlRates &candle)
   {
      return CMathUtils::SafeDivide(
         LowerWick(candle),
         Range(candle),
         0.0
      );
   }

   static bool HasLargeBody(
      const MqlRates &candle,
      const double minimum_body_ratio = 0.60
   )
   {
      return (
         BodyRatio(candle) >=
         minimum_body_ratio
      );
   }

   static bool ClosesInUpperRange(
      const MqlRates &candle,
      const double threshold = 0.75
   )
   {
      const double range = Range(candle);

      if(range <= DBL_EPSILON)
         return false;

      const double close_position =
         (candle.close - candle.low) /
         range;

      return close_position >= threshold;
   }

   static bool ClosesInLowerRange(
      const MqlRates &candle,
      const double threshold = 0.25
   )
   {
      const double range = Range(candle);

      if(range <= DBL_EPSILON)
         return false;

      const double close_position =
         (candle.close - candle.low) /
         range;

      return close_position <= threshold;
   }

   static bool ContainsPrice(
      const MqlRates &candle,
      const double price
   )
   {
      return (
         price >= candle.low &&
         price <= candle.high
      );
   }
};

#endif
