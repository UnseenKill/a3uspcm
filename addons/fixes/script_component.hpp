#define COMPONENT fixes

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_FIXES
    #define DEBUG_MODE_FULL
#endif

#define A3A_COMPAT_OVERRIDES {"A3A_fnc_buyVehicleDialog"}

#include "\z\a3uspcm\addons\main\script_mod.hpp"

#define CARGO_LOAD_MAX_DISTANCE 50
