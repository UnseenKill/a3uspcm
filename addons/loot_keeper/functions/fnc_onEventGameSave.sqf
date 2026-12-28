#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_onEventGameSave

Description:
    CBA_EVENT_SERVER_GAME_SAVE event handler

Parameters:
    0: _saveData - A3U save data hashmap for third-party addons <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventGameSave),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

_saveData set[QADDON, createHashMapFromArray(GVAR(lootKeepers) apply {
    private _box = _x;
    private _uuid = _box getVariable QGVAR(uuid);
    private _data = [_box] call FUNC(dataSerialize);

    TRACE_3(QFUNC(onEventGameSave),_uuid,_box,_data);

    [_uuid, _data]
})];

nil;
