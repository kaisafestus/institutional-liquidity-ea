#ifndef ILTE_VALIDATION_UTILS_MQH
#define ILTE_VALIDATION_UTILS_MQH

#include "SymbolUtils.mqh"
#include "PriceUtils.mqh"

class CValidationUtils
{
public:
   static bool IsFinite(const double value)
   {
      return MathIsValidNumber(value);
   }

   static bool IsPositive(const double value)
   {
      return (
         IsFinite(value) &&
         value > 0.0
      );
   }

   static bool IsNonNegative(const double value)
   {
      return (
         IsFinite(value) &&
         value >= 0.0
      );
   }

   static bool IsValidPrice(const double price)
   {
      return IsPositive(price);
   }

   static bool IsValidPriceRange(
      const double low,
      const double high
   )
   {
      return (
         IsValidPrice(low) &&
         IsValidPrice(high) &&
         high >= low
      );
   }

   static bool IsValidVolume(
      const string symbol,
      const double volume
   )
   {
      if(!IsPositive(volume))
         return false;

      const double minimum =
         CSymbolUtils::VolumeMinimum(symbol);

      const double maximum =
         CSymbolUtils::VolumeMaximum(symbol);

      const double step =
         CSymbolUtils::VolumeStep(symbol);

      if(
         minimum <= 0.0 ||
         maximum <= 0.0 ||
         step <= 0.0
      )
      {
         return false;
      }

      if(
         volume < minimum ||
         volume > maximum
      )
      {
         return false;
      }

      const double steps =
         (volume - minimum) /
         step;

      return (
         MathAbs(
            steps -
            MathRound(steps)
         ) <= 0.00000001
      );
   }

   static bool IsValidStopDistance(
      const string symbol,
      const double entry_price,
      const double stop_price
   )
   {
      if(
         !IsValidPrice(entry_price) ||
         !IsValidPrice(stop_price)
      )
      {
         return false;
      }

      const long stops_level =
         CSymbolUtils::StopsLevel(symbol);

      const double minimum_distance =
         CPriceUtils::PointsToPrice(
            symbol,
            (double)stops_level
         );

      const double actual_distance =
         CPriceUtils::Distance(
            entry_price,
            stop_price
         );

      return (
         actual_distance >=
         minimum_distance
      );
   }

   static bool IsValidRewardRisk(
      const double risk_distance,
      const double reward_distance,
      const double minimum_ratio = 1.0
   )
   {
      if(
         !IsPositive(risk_distance) ||
         !IsPositive(reward_distance) ||
         !IsPositive(minimum_ratio)
      )
      {
         return false;
      }

      const double ratio =
         reward_distance /
         risk_distance;

      return ratio >= minimum_ratio;
   }

   static bool IsValidCandle(
      const MqlRates &candle
   )
   {
      if(
         !IsValidPrice(candle.open) ||
         !IsValidPrice(candle.high) ||
         !IsValidPrice(candle.low) ||
         !IsValidPrice(candle.close)
      )
      {
         return false;
      }

      if(candle.high < candle.low)
         return false;

      if(
         candle.open > candle.high ||
         candle.open < candle.low
      )
      {
         return false;
      }

      if(
         candle.close > candle.high ||
         candle.close < candle.low
      )
      {
         return false;
      }

      return true;
   }
};

#endif
