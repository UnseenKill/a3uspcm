#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_onEventGameLoad

Description:
    CBA_EVENT_SERVER_GAME_LOAD event handler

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
TRACE_1(QFUNC(onEventGameLoad),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

if !(QADDON in _saveData) exitWith {
    LOG_1("No loot keeper data found in save data (key ""%1"")",QADDON);
};

LOG_1("Restoring loot keeper data from save data (key ""%1"")",QADDON);

_saveData get QADDON apply {
    private _uuid = _x;
    private _data = _y;
    private _box = GVAR(lootKeepers) get _uuid;

    if !assert(!isNil "_box") then {
        ERROR_1("Loot keeper box with UUID %1 not found",_uuid);
        continue;
    };

    TRACE_2(QFUNC(onEventGameLoad),_uuid,_data);

    [_box, _data] call FUNC(dataUnserialize);
};

nil;
