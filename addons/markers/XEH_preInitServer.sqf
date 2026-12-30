#include "script_component.hpp"

#include "\x\A3A\addons\core\Includes\script_macros_defines.hpp"
#include "\x\A3A\addons\core\Includes\cba_events.hpp"

#ifndef CBA_EVENT_SERVER_GAME_NEW
GVAR(storedMarkers) = createHashMap;
#else
[CBA_EVENT_SERVER_GAME_NEW, {
    GVAR(storedMarkers) = createHashMap;
}] call CBA_fnc_addEventHandler;
#endif // CBA_EVENT_SERVER_GAME_NEW

[CBA_EVENT_SERVER_GAME_LOAD, {
    if !assert(params[
        ["_saveData", nil, [createHashMap]]
    ]) exitWith {};

    LOG("loading stored markers");

    if !(QGVAR(storedMarkers) in _saveData) then {
        LOG("no stored markers found in save data");
        GVAR(storedMarkers) = createHashMap;
    } else {
        // We're transforming the stored markers hashmap into an array with
        // custom keys below, so we're also not pulling a hashmap from save data.
        GVAR(storedMarkers) = createHashMapFromArray(_saveData get QGVAR(storedMarkers));
    };

    GVAR(storedMarkers) apply { TRACE_2(CBA_EVENT_SERVER_GAME_LOAD,_x,_y) };
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_SERVER_GAME_SAVE, {
    if !assert(params[
        ["_saveData", nil, [createHashMap]]
    ]) exitWith {};

    LOG("saving permanent markers");
    _saveData deleteAt QGVAR(storedMarkers);

    if (isNil QGVAR(storedMarkers)) exitWith {};
    if !(GVAR(storedMarkers) isEqualType createHashMap) exitWith {
        WARNING("Invalid markers data type, expected hash map");
        TRACE_1("invalid value",GVAR(storedMarkers));
    };

    GVAR(storedMarkers) apply { TRACE_2(CBA_EVENT_SERVER_GAME_SAVE,_x,_y) };

    private _index = 499;
    private _storedData = GVAR(storedMarkers) apply {
        INC(_index);
        private _id = format["%1#%2", QGVAR(markerId), _index];
        TRACE_3(CBA_EVENT_SERVER_GAME_SAVE,_x,_id,_y);
        [_id, _y];
    };

    _saveData set[QGVAR(storedMarkers), _storedData];
}] call CBA_fnc_addEventHandler;

nil;
