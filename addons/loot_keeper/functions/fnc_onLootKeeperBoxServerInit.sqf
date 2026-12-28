#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_onLootKeeperBoxServerInit

Description:
    CBA InitPost event handler for server-side initialization

Parameters:
    0: _box - Loot keeper box object <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onLootKeeperBoxServerInit),_this);

if !assert(params[
    ["_box", nil, [objNull]]
]) exitWith {};

if !assert(!isNull _box) exitWith {};

GVAR(lootKeepers) pushBackUnique _box;

// Initialize fresh UUID; will be overwritten by save data setter if available
_box setVariable[QGVAR(uuid), [] call CBA_fnc_createUUID];

INFO_2("Initialized loot keeper box %1 with UUID %2",_box,_box getVariable QGVAR(uuid));

// Register event handlers
_box addEventHandler["Deleted", LINKFUNC(onLootKeeperBoxDeleted)];
_box addEventHandler["Killed", LINKFUNC(onLootKeeperBoxDeleted)];

nil;
