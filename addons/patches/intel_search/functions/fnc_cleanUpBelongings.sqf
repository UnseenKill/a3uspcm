#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_patches_intel_search_fnc_cleanUpBelongings

Description:
    Clean up the belongings of a squad leader after a while

Parameters:
    0: _unit - Squad leader unit <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(cleanUpBelongings),_this);

if !assert(canSuspend) exitWith {};
if !assert(params[
    ["_unit", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _unit) exitWith {};

if (_unit getVariable[QGVAR(hasCleanUpHandler), false]) exitWith {};
_unit setVariable[QGVAR(hasCleanUpHandler), true];

uiSleep round(180 + random 180);

LOG_1("Cleaning up belongings for %1",_unit);

private _belongings = _unit getVariable[QGVAR(belongings), []];
deleteVehicle _belongings;
_unit setVariable[QGVAR(belongings), nil];
_unit setVariable[QGVAR(hasCleanUpHandler), false];

nil;
