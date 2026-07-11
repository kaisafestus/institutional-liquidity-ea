#ifndef ILTE_CONFIG_VALIDATOR_MQH
#define ILTE_CONFIG_VALIDATOR_MQH

#include "Config.mqh"

class CConfigValidator
{
public:
   bool Validate(
      const CConfig &config,
      string &error_message
   )
   {
      error_message = "";

      if(config.MagicNumber() <= 0)
      {
         error_message =
            "Magic number must be greater than zero.";

         return false;
      }

      if(config.RiskPercent() <= 0.0)
      {
         error_message =
            "Risk percent must be greater than zero.";

         return false;
      }

      if(config.RiskPercent() > 10.0)
      {
         error_message =
            "Risk percent exceeds engine safety limit of 10%.";

         return false;
      }

      if(config.RewardRisk() < 1.0)
      {
         error_message =
            "Reward/risk ratio must be at least 1.0.";

         return false;
      }

      if(config.RewardRisk() > 20.0)
      {
         error_message =
            "Reward/risk ratio exceeds supported limit.";

         return false;
      }

      if(config.FileLogging() &&
         config.LogFileName() == "")
      {
         error_message =
            "Log file name cannot be empty when file logging is enabled.";

         return false;
      }

      return true;
   }
};

#endif
