#property copyright "Institutional Liquidity Engine"
#property version   "1.000"
#property strict
#property description "Institutional Liquidity Trading Engine"

#include "Core/Application.mqh"

CApplication Application;

int OnInit()
{
   return Application.Initialize();
}

void OnTick()
{
   Application.Run();
}

void OnDeinit(const int reason)
{
   Application.Shutdown(reason);
}
