#property script_show_inputs
#property version "1.000"

#include "../../src/MarketData/MarketDataTypes.mqh"
#include "../../src/MarketData/SymbolSnapshot.mqh"
#include "../../src/MarketData/CandleSeries.mqh"

void AssertRuntime(
   const bool condition,
   const string test_name
)
{
   if(condition)
   {
      Print(
         "[MARKET_DATA_TEST][PASS] ",
         test_name
      );

      return;
   }

   Print(
      "[MARKET_DATA_TEST][FAIL] ",
      test_name
   );
}

void PrintCandle(
   const string prefix,
   const MqlRates &candle
)
{
   PrintFormat(
      "[MARKET_DATA_TEST][CANDLE] %s time=%s open=%.8f high=%.8f low=%.8f close=%.8f tick_volume=%I64d spread=%d",
      prefix,
      TimeToString(
         candle.time,
         TIME_DATE | TIME_SECONDS
      ),
      candle.open,
      candle.high,
      candle.low,
      candle.close,
      candle.tick_volume,
      candle.spread
   );
}

void OnStart()
{
   Print(
      "[MARKET_DATA_TEST] ========================================"
   );

   Print(
      "[MARKET_DATA_TEST] Runtime verification started."
   );

   PrintFormat(
      "[MARKET_DATA_TEST] Symbol=%s Timeframe=%s",
      _Symbol,
      EnumToString(_Period)
   );

   CSymbolSnapshot symbol_snapshot;

   const bool snapshot_result =
      symbol_snapshot.Capture(_Symbol);

   AssertRuntime(
      snapshot_result,
      "Symbol snapshot refresh"
   );

   if(snapshot_result)
   {
      AssertRuntime(
         symbol_snapshot.IsValid(),
         "Symbol snapshot validity"
      );

      AssertRuntime(
         symbol_snapshot.Bid() > 0.0,
         "Bid is positive"
      );

      AssertRuntime(
         symbol_snapshot.Ask() > 0.0,
         "Ask is positive"
      );

      AssertRuntime(
         symbol_snapshot.Ask() >= symbol_snapshot.Bid(),
         "Ask is greater than or equal to bid"
      );

      AssertRuntime(
         symbol_snapshot.Point() > 0.0,
         "Point size is positive"
      );

      AssertRuntime(
         symbol_snapshot.Digits() >= 0,
         "Symbol digits are valid"
      );

      PrintFormat(
         "[MARKET_DATA_TEST][SNAPSHOT] symbol=%s bid=%.8f ask=%.8f spread_points=%.2f point=%.10f digits=%d",
         symbol_snapshot.Symbol(),
         symbol_snapshot.Bid(),
         symbol_snapshot.Ask(),
         symbol_snapshot.SpreadPoints(),
         symbol_snapshot.Point(),
         symbol_snapshot.Digits()
      );
   }

   CCandleSeries candles;

   const bool candle_result =
      candles.Load(
         _Symbol,
         _Period,
         100
      );

   AssertRuntime(
      candle_result,
      "Candle series load"
   );

   if(candle_result)
   {
      AssertRuntime(
         candles.IsValid(),
         "Candle series ready"
      );

      AssertRuntime(
         candles.Count() > 0,
         "Candle count is positive"
      );

      AssertRuntime(
         candles.Count() >= 3,
         "At least three candles loaded"
      );

      PrintFormat(
         "[MARKET_DATA_TEST][SERIES] count=%d",
         candles.Count()
      );

      if(candles.Count() >= 3)
      {
         MqlRates candle_zero;
         MqlRates candle_one;
         MqlRates candle_two;

         const bool candle_zero_result =
            candles.Get(0, candle_zero);

         const bool candle_one_result =
            candles.Get(1, candle_one);

         const bool candle_two_result =
            candles.Get(2, candle_two);

         AssertRuntime(
            candle_zero_result,
            "Read candle index zero"
         );

         AssertRuntime(
            candle_one_result,
            "Read candle index one"
         );

         AssertRuntime(
            candle_two_result,
            "Read candle index two"
         );

         if(
            candle_zero_result &&
            candle_one_result &&
            candle_two_result
         )
         {
            PrintCandle(
               "index=0",
               candle_zero
            );

            PrintCandle(
               "index=1",
               candle_one
            );

            PrintCandle(
               "index=2",
               candle_two
            );

            AssertRuntime(
               candle_zero.high >= candle_zero.low,
               "Candle zero high/low integrity"
            );

            AssertRuntime(
               candle_one.high >= candle_one.low,
               "Candle one high/low integrity"
            );

            AssertRuntime(
               candle_two.high >= candle_two.low,
               "Candle two high/low integrity"
            );

            AssertRuntime(
               candle_zero.open > 0.0 &&
               candle_zero.high > 0.0 &&
               candle_zero.low > 0.0 &&
               candle_zero.close > 0.0,
               "Candle zero OHLC values positive"
            );

            AssertRuntime(
               candle_zero.time > 0,
               "Candle zero timestamp valid"
            );

            AssertRuntime(
               candle_zero.time >= candle_one.time,
               "Series indexing is newest to oldest"
            );

            AssertRuntime(
               candle_one.time >= candle_two.time,
               "Historical candle ordering"
            );
         }
      }
   }

   Print(
      "[MARKET_DATA_TEST] Runtime verification completed."
   );

   Print(
      "[MARKET_DATA_TEST] ========================================"
   );
}
