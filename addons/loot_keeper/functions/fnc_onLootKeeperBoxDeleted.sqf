#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_onLootKeeperBoxDeleted

Description:
    Arma Deleted/Killed event handler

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
TRACE_1(QFUNC(onLootKeeperBoxDeleted),_this);

if !assert(params[
    ["_box", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _box) exitWith {};

INFO_1("Deleting reference to loot keeper box %1",_box getVariable QGVAR(uuid));

// Also remove null entries; they shouldn't _be_ there, but just in case
GVAR(lootKeepers) = GVAR(lootKeepers) - [_box, objNull];

nil;
