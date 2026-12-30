#include "script_component.hpp"

LOG("Post-init client script executed.");

[CBA_EVENT_A3U_FLAGACTION_BEFORE, LINKFUNC(onEventFlagActionBefore)] call CBA_fnc_addEventHandler;

nil;
