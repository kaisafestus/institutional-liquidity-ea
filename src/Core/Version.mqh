#ifndef ILTE_VERSION_MQH
#define ILTE_VERSION_MQH

#define ILTE_PRODUCT_NAME       "Institutional Liquidity Engine"
#define ILTE_PRODUCT_SHORT_NAME "ILTE"

#define ILTE_VERSION_MAJOR      0
#define ILTE_VERSION_MINOR      1
#define ILTE_VERSION_PATCH      0
#define ILTE_VERSION_BUILD      1

string ILTEVersion()
{
   return StringFormat(
      "%d.%d.%d.%d",
      ILTE_VERSION_MAJOR,
      ILTE_VERSION_MINOR,
      ILTE_VERSION_PATCH,
      ILTE_VERSION_BUILD
   );
}

string ILTEProductVersion()
{
   return ILTE_PRODUCT_NAME + " v" + ILTEVersion();
}

#endif
