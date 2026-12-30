#define COMPONENT compat_ef

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_COMPAT_EF
    #define DEBUG_MODE_FULL
#endif

#define A3A_COMPAT_NO_OVERRIDES
#define A3A_COMPAT_TYPE configOnly

#include "\z\a3uspcm\addons\main\script_mod.hpp"
