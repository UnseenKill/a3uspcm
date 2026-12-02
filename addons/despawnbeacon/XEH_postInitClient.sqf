#include "script_component.hpp"

[] call FUNC(initItemContextMenu);

[CBA_EVENT_DSB_POSTINIT, LINKFUNC(onClientPostInitDSB)] call CBA_fnc_addEventHandler;

nil;
