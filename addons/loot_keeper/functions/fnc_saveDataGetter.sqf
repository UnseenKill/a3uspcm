#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_saveDataGetter

Description:
    A3U callback when loot keeper box is loaded from a save game

Parameters:
    0: _box - the loot keeper box object <OBJECT>

Optional:

Returns:
    Loot keeper data <HASHMAP>

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(saveDataGetter),_this);

if !assert(params[
    ["_box", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _box) exitWith {};

createHashMapFromArray[
    ["uuid", _box getVariable QGVAR(uuid)]
];
