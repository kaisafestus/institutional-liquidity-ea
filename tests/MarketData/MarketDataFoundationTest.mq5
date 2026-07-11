#property strict
#property version "1.000"

#include "../../src/MarketData/MarketDataTypes.mqh"
#include "../../src/MarketData/SymbolSnapshot.mqh"
#include "../../src/MarketData/CandleSeries.mqh"

void PrintResult(
   const string name,
   const bool passed
)
{
   Print(
      "[MARKET_DATA_TEST][",
      passed ? "PASS" : "FAIL",
      "] ",
      name
   );
}

void OnStart()
{
   Print(
      "[MARKET_DATA_TEST] ===== PHASE 5.1-5.3 START ====="
   );

   CSymbolSnapshot symbol_snapshot;

   const bool symbol_captured =
      symbol_snapshot.Capture(_Symbol);

   PrintResult(
      "SymbolSnapshot.Capture",
      symbol_captured
   );

   PrintResult(
      "SymbolSnapshot.Valid",
      symbol_snapshot.IsValid()
   );

   PrintResult(
      "SymbolSnapshot.Point",
      symbol_snapshot.Point() > 0.0
   );

   PrintResult(
      "SymbolSnapshot.TickSize",
      symbol_snapshot.TickSize() > 0.0
   );

   PrintResult(
      "SymbolSnapshot.BidAsk",
      (
         symbol_snapshot.Bid() > 0.0 &&
         symbol_snapshot.Ask() >=
         symbol_snapshot.Bid()
      )
   );

   PrintResult(
      "SymbolSnapshot.Volume",
      (
         symbol_snapshot.VolumeMinimum() > 0.0 &&
         symbol_snapshot.VolumeMaximum() >=
         symbol_snapshot.VolumeMinimum() &&
         symbol_snapshot.VolumeStep() > 0.0
      )
   );

   Print(
      "[MARKET_DATA_TEST] Symbol=",
      symbol_snapshot.Symbol(),
      " Bid=",
      DoubleToString(
         symbol_snapshot.Bid(),
         symbol_snapshot.Digits()
      ),
      " Ask=",
      DoubleToString(
         symbol_snapshot.Ask(),
         symbol_snapshot.Digits()
      ),
      " SpreadPoints=",
      DoubleToString(
         symbol_snapshot.SpreadPoints(),
         2
      )
   );

   CCandleSeries candles;

   const bool loaded =
      candles.Load(
         _Symbol,
         _Period,
         200
      );

   PrintResult(
      "CandleSeries.Load",
      loaded
   );

   PrintResult(
      "CandleSeries.Valid",
      candles.IsValid()
   );

   PrintResult(
      "CandleSeries.Count",
      candles.Count() > 1
   );

   MqlRates current_candle;
   MqlRates closed_candle;

   ZeroMemory(current_candle);
   ZeroMemory(closed_candle);

   PrintResult(
      "CandleSeries.Current",
      candles.Current(current_candle)
   );

   PrintResult(
      "CandleSeries.LastClosed",
      candles.LastClosed(closed_candle)
   );

   PrintResult(
      "CandleSeries.SeriesOrdering",
      (
         current_candle.time >=
         closed_candle.time
      )
   );

   SILTECandleSnapshot candle_snapshot;

   candle_snapshot.Reset();

   const bool snapshot_loaded =
      candles.GetSnapshot(
         1,
         candle_snapshot
      );

   PrintResult(
      "CandleSeries.Snapshot",
      snapshot_loaded
   );

   PrintResult(
      "CandleSeries.SnapshotTime",
      candle_snapshot.time > 0
   );

   const double highest =
      candles.HighestHigh(
         1,
         50
      );

   const double lowest =
      candles.LowestLow(
         1,
         50
      );

   PrintResult(
      "CandleSeries.HighestHigh",
      highest > 0.0
   );

   PrintResult(
      "CandleSeries.LowestLow",
      lowest > 0.0
   );

   PrintResult(
      "CandleSeries.RangeIntegrity",
      highest >= lowest
   );

   const SILTECandleSeriesMetadata metadata =
      candles.Metadata();

   PrintResult(
      "CandleSeries.Metadata",
      (
         metadata.valid &&
         metadata.loaded_count > 0 &&
         metadata.loaded_at > 0
      )
   );

   Print(
      "[MARKET_DATA_TEST] Loaded=",
      metadata.loaded_count,
      " Timeframe=",
      EnumToString(metadata.timeframe),
      " Newest=",
      TimeToString(
         metadata.newest_bar_time,
         TIME_DATE | TIME_SECONDS
      ),
      " Oldest=",
      TimeToString(
         metadata.oldest_bar_time,
         TIME_DATE | TIME_SECONDS
      )
   );

   Print(
      "[MARKET_DATA_TEST] Highest50=",
      DoubleToString(
         highest,
         symbol_snapshot.Digits()
      ),
      " Lowest50=",
      DoubleToString(
         lowest,
         symbol_snapshot.Digits()
      )
   );

   Print(
      "[MARKET_DATA_TEST] ===== PHASE 5.1-5.3 END ====="
   );
}
