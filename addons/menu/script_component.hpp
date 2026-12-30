#define COMPONENT menu

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_MENU
    #define DEBUG_MODE_FULL
#endif

#define A3A_COMPAT_OVERRIDES {"A3A_fnc_enemyNearCheck"}

#include "\z\a3uspcm\addons\main\script_mod.hpp"

// Container must be closer than this many meters to arsenal box to unlock arsenal interactions
#define ARSENAL_INTERACTION_RADIUS 20

#define INTEL_CLEANUP_INTERVAL 10
#define INTEL_MARKER_RADIUS 8
#define MAX_CM_SHORTCUTS 8
#define MENU_SUBJECT_ID QUOTE(DOUBLES(ADDON,DiarySubject))
#define STRAGGLERS_MIN_DISTANCE 100
#define TELEPORT_BACK_TIMEOUT 180
