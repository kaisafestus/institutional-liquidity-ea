#ifndef ILTE_MATH_UTILS_MQH
#define ILTE_MATH_UTILS_MQH

class CMathUtils
{
public:
   static double Abs(const double value)
   {
      return MathAbs(value);
   }

   static double Min(
      const double first,
      const double second
   )
   {
      return MathMin(first, second);
   }

   static double Max(
      const double first,
      const double second
   )
   {
      return MathMax(first, second);
   }

   static double Clamp(
      const double value,
      const double minimum,
      const double maximum
   )
   {
      if(value < minimum)
         return minimum;

      if(value > maximum)
         return maximum;

      return value;
   }

   static bool IsNearlyEqual(
      const double first,
      const double second,
      const double epsilon = 0.00000001
   )
   {
      return (
         MathAbs(first - second) <= epsilon
      );
   }

   static bool IsGreater(
      const double first,
      const double second,
      const double epsilon = 0.00000001
   )
   {
      return (
         first > second + epsilon
      );
   }

   static bool IsLess(
      const double first,
      const double second,
      const double epsilon = 0.00000001
   )
   {
      return (
         first < second - epsilon
      );
   }

   static bool IsBetween(
      const double value,
      const double minimum,
      const double maximum,
      const bool inclusive = true
   )
   {
      if(minimum > maximum)
         return false;

      if(inclusive)
      {
         return (
            value >= minimum &&
            value <= maximum
         );
      }

      return (
         value > minimum &&
         value < maximum
      );
   }

   static double SafeDivide(
      const double numerator,
      const double denominator,
      const double fallback = 0.0
   )
   {
      if(MathAbs(denominator) <= DBL_EPSILON)
         return fallback;

      return numerator / denominator;
   }

   static double Percentage(
      const double value,
      const double percent
   )
   {
      return value * percent / 100.0;
   }

   static double PercentageChange(
      const double previous_value,
      const double current_value
   )
   {
      if(MathAbs(previous_value) <= DBL_EPSILON)
         return 0.0;

      return (
         (current_value - previous_value) /
         previous_value
      ) * 100.0;
   }

   static double Range(
      const double high,
      const double low
   )
   {
      return MathAbs(high - low);
   }

   static double Midpoint(
      const double first,
      const double second
   )
   {
      return (first + second) / 2.0;
   }
};

#endif
