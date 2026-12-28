#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_saveDataSetter

Description:
    A3U callback when loot keeper box is saved to a save game

Parameters:
    0: _box - the loot keeper box object <OBJECT>
    1: _saveData - loot keeper data <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(saveDataSetter),_this);

if !assert(params[
    ["_box", nil, [objNull]],
    ["_saveData", nil, [createHashMap]]
]) exitWith {};
if !assert(!isNull _box) exitWith {};

_box setVariable[QGVAR(uuid), _saveData get "uuid"];

nil;
