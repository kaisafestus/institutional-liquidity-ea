#property strict
#property version "001.001"

#include "../../src/Utils/MathUtils.mqh"
#include "../../src/Utils/SymbolUtils.mqh"
#include "../../src/Utils/PriceUtils.mqh"
#include "../../src/Utils/CandleUtils.mqh"
#include "../../src/Utils/TimeUtils.mqh"
#include "../../src/Utils/ValidationUtils.mqh"

void PrintResult(
   const string test_name,
   const bool passed
)
{
   Print(
      "[UTILS_TEST][",
      passed ? "PASS" : "FAIL",
      "] ",
      test_name
   );
}

void OnStart()
{
   Print(
      "[UTILS_TEST] ===== PHASE 4 START ====="
   );

   PrintResult(
      "Math.Clamp",
      CMathUtils::Clamp(
         15.0,
         0.0,
         10.0
      ) == 10.0
   );

   PrintResult(
      "Math.SafeDivide",
      CMathUtils::SafeDivide(
         10.0,
         2.0
      ) == 5.0
   );

   PrintResult(
      "Math.Midpoint",
      CMathUtils::Midpoint(
         10.0,
         20.0
      ) == 15.0
   );

   const double point =
      CSymbolUtils::Point(_Symbol);

   const double tick_size =
      CSymbolUtils::TickSize(_Symbol);

   PrintResult(
      "Symbol.Point",
      point > 0.0
   );

   PrintResult(
      "Symbol.TickSize",
      tick_size > 0.0
   );

   const double bid =
      CSymbolUtils::Bid(_Symbol);

   const double ask =
      CSymbolUtils::Ask(_Symbol);

   PrintResult(
      "Symbol.Bid",
      bid > 0.0
   );

   PrintResult(
      "Symbol.Ask",
      ask > 0.0
   );

   PrintResult(
      "Price.PointConversion",
      CMathUtils::IsNearlyEqual(
         CPriceUtils::PriceToPoints(
            _Symbol,
            CPriceUtils::PointsToPrice(
               _Symbol,
               10.0
            )
         ),
         10.0
      )
   );

   MqlRates rates[];

   ArraySetAsSeries(
      rates,
      true
   );

   const int copied =
      CopyRates(
         _Symbol,
         _Period,
         0,
         3,
         rates
      );

   PrintResult(
      "Market.CopyRates",
      copied >= 3
   );

   if(copied >= 3)
   {
      const MqlRates candle =
         rates[1];

      PrintResult(
         "Validation.Candle",
         CValidationUtils::IsValidCandle(
            candle
         )
      );

      PrintResult(
         "Candle.Range",
         CCandleUtils::Range(candle) >= 0.0
      );

      PrintResult(
         "Candle.Body",
         CCandleUtils::Body(candle) >= 0.0
      );

      PrintResult(
         "Candle.Wicks",
         (
            CCandleUtils::UpperWick(candle) >= 0.0 &&
            CCandleUtils::LowerWick(candle) >= 0.0
         )
      );

      const double component_total =
         CCandleUtils::UpperWick(candle) +
         CCandleUtils::Body(candle) +
         CCandleUtils::LowerWick(candle);

      PrintResult(
         "Candle.ComponentIntegrity",
         CMathUtils::IsNearlyEqual(
            component_total,
            CCandleUtils::Range(candle),
            point
         )
      );

      PrintResult(
         "Candle.Midpoint",
         CCandleUtils::ContainsPrice(
            candle,
            CCandleUtils::Midpoint(candle)
         )
      );

      Print(
         "[UTILS_TEST] CandleTime=",
         TimeToString(
            candle.time,
            TIME_DATE | TIME_SECONDS
         )
      );

      Print(
         "[UTILS_TEST] BodyRatio=",
         DoubleToString(
            CCandleUtils::BodyRatio(candle),
            4
         )
      );
   }

   const datetime now =
      TimeCurrent();

   PrintResult(
      "Time.Hour",
      (
         CTimeUtils::Hour(now) >= 0 &&
         CTimeUtils::Hour(now) <= 23
      )
   );

   PrintResult(
      "Time.Minute",
      (
         CTimeUtils::Minute(now) >= 0 &&
         CTimeUtils::Minute(now) <= 59
      )
   );

   PrintResult(
      "Time.StartOfDay",
      CTimeUtils::StartOfDay(now) > 0
   );

   PrintResult(
      "Time.SameDay",
      CTimeUtils::IsSameDay(
         now,
         now
      )
   );

   PrintResult(
      "Time.FullDayRange",
      CTimeUtils::IsWithinMinuteRange(
         now,
         0,
         1439
      )
   );

   PrintResult(
      "Validation.Price",
      CValidationUtils::IsValidPrice(
         bid
      )
   );

   PrintResult(
      "Validation.PriceRange",
      CValidationUtils::IsValidPriceRange(
         bid,
         ask
      )
   );

   PrintResult(
      "Validation.RewardRisk3R",
      CValidationUtils::IsValidRewardRisk(
         100.0,
         300.0,
         3.0
      )
   );

   const double minimum_volume =
      CSymbolUtils::VolumeMinimum(
         _Symbol
      );

   PrintResult(
      "Validation.MinimumVolume",
      CValidationUtils::IsValidVolume(
         _Symbol,
         minimum_volume
      )
   );

   Print(
      "[UTILS_TEST] Symbol=",
      _Symbol,
      " Point=",
      DoubleToString(
         point,
         CSymbolUtils::Digits(_Symbol)
      ),
      " TickSize=",
      DoubleToString(
         tick_size,
         CSymbolUtils::Digits(_Symbol)
      )
   );

   Print(
      "[UTILS_TEST] ===== PHASE 4 END ====="
   );
}
