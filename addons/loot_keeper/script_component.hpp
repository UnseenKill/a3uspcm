#define COMPONENT loot_keeper

// #define DEBUG_MODE_NORMAL
#define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_LOOT_KEEPER
    #define DEBUG_MODE_FULL
#endif

#define A3A_COMPAT_NO_OVERRIDES
#define A3A_COMPAT_TYPE configOnly

#include "\z\a3uspcm\addons\main\script_mod.hpp"
#include "\x\A3A\addons\core\Includes\script_macros_defines.hpp"
#include "\x\A3A\addons\core\Includes\cba_events.hpp"
