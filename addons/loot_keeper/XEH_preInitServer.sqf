#include "script_component.hpp"

GVAR(lootKeepers) = createHashMap;

[CBA_EVENT_SERVER_GAME_LOAD, LINKFUNC(onEventGameLoad)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SERVER_GAME_SAVE, LINKFUNC(onEventGameSave)] call CBA_fnc_addEventHandler;

nil;
