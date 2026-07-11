#ifndef ILTE_ENVIRONMENT_VALIDATOR_MQH
#define ILTE_ENVIRONMENT_VALIDATOR_MQH

#include "ConfigTypes.mqh"

class CEnvironmentValidator
{
public:
   void Inspect(SILTEEnvironmentState &state)
   {
      state.terminal_connected =
         (bool)TerminalInfoInteger(TERMINAL_CONNECTED);

      state.terminal_trade_allowed =
         (bool)TerminalInfoInteger(TERMINAL_TRADE_ALLOWED);

      state.account_trade_allowed =
         (bool)AccountInfoInteger(ACCOUNT_TRADE_ALLOWED);

      state.expert_trade_allowed =
         (bool)AccountInfoInteger(ACCOUNT_TRADE_EXPERT);

      state.symbol_selected =
         (bool)SymbolInfoInteger(_Symbol, SYMBOL_SELECT);

      state.symbol_synchronized =
         SymbolIsSynchronized(_Symbol);

      state.terminal_build =
         TerminalInfoInteger(TERMINAL_BUILD);

      state.account_leverage =
         AccountInfoInteger(ACCOUNT_LEVERAGE);
   }

   bool Validate(
      const SILTEEnvironmentState &state,
      string &error_message
   )
   {
      error_message = "";

      if(!state.terminal_connected)
      {
         error_message =
            "Terminal is not connected to the trade server.";

         return false;
      }

      if(!state.symbol_selected)
      {
         error_message =
            "Current symbol is not selected.";

         return false;
      }

      if(!state.symbol_synchronized)
      {
         error_message =
            "Current symbol is not synchronized.";

         return false;
      }

      return true;
   }

   bool TradingAvailable(
      const SILTEEnvironmentState &state
   )
   {
      return (
         state.terminal_trade_allowed &&
         state.account_trade_allowed &&
         state.expert_trade_allowed
      );
   }
};

#endif
