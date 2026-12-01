#include "script_component.hpp"

[] call FUNC(initVanillaInteractions);

["ACE_controlledUAV", LINKFUNC(addDroneActions)] call CBA_fnc_addEventHandler;

nil;
