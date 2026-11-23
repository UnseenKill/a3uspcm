#include "script_component.hpp"

#include "\x\A3A\addons\core\Includes\script_macros_defines.hpp"
#include "\x\A3A\addons\core\Includes\cba_events.hpp"

[CBA_EVENT_MENU_SYNCGVAR, {
    if !assert(params[
        ["_player", nil, [objNull]],
        ["_gvarName", nil, [""]],
        ["_value", nil]
    ]) exitWith {};

    if (_player isNotEqualTo theBoss) exitWith { LOG_2("Ignoring syncGVAR event from non-boss player %1 (variable %2)",str name _player,str _gvarName) };
    if (_gvarName find QUOTE(ADDON) isNotEqualTo 0) exitWith { LOG_1("Ignoring syncGVAR event with invalid gvar name %1",str _gvarName) };

    TRACE_2(QFUNC(syncGVAR),_gvarName,_value);
    private _oldValue = missionNamespace getVariable [_gvarName, []];
    missionNamespace setVariable[_gvarName, _value, true];

    if ((_gvarName isEqualTo QGVAR(AdditionalStatics) || { _gvarName isEqualTo QGVAR(AdditionalVehicles) }) && { _value isEqualType [] }) then {
        private _oldClasses = [];
        if (_oldValue isEqualType []) then {
            _oldClasses = _oldValue apply { _x select 0 };
        };

        private _newClasses = _value apply { _x select 0 };

        (_oldClasses - _newClasses) apply {
            server setVariable[_x, nil, true];
        };

        _value apply {
            _x params[["_className","",[""]],["_price",0,[0]]];
            server setVariable[_className, _price, true];
        };
    };
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_SERVER_GAME_LOAD, {
    call FUNC(loadAdditionalBuildables);
    call FUNC(loadAdditionalStatics);
    call FUNC(loadAdditionalUndercoverVehicles);
    call FUNC(loadAdditionalVehicles);
    call FUNC(loadMarkerSizes);
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_SERVER_GAME_SAVE, {
    if !assert(params[
        ["_saveData", nil, [createHashMap]]
    ]) exitWith {};

    LOG("saving game variables");

    if (!isNil QGVAR(AdditionalBuildables) && { GVAR(AdditionalBuildables) isEqualType [] }) then {
        _saveData set[QGVAR(AdditionalBuildables), +GVAR(AdditionalBuildables)];
    };

    if (!isNil QGVAR(AdditionalStatics) && { GVAR(AdditionalStatics) isEqualType [] }) then {
        _saveData set[QGVAR(AdditionalStatics), +GVAR(AdditionalStatics)];
    };

    if (!isNil QGVAR(AdditionalUndercoverVehicles) && { GVAR(AdditionalUndercoverVehicles) isEqualType [] }) then {
        _saveData set[QGVAR(AdditionalUndercoverVehicles), +GVAR(AdditionalUndercoverVehicles)];
    };

    if (!isNil QGVAR(AdditionalVehicles) && { GVAR(AdditionalVehicles) isEqualType [] }) then {
        _saveData set[QGVAR(AdditionalVehicles), +GVAR(AdditionalVehicles)];
    };

    if (!isNil QGVAR(MarkerSizes) && { GVAR(MarkerSizes) isEqualType createHashMap }) then {
        _saveData set[QGVAR(MarkerSizes), +GVAR(MarkerSizes)];
    };

    // We accept a client/server "scope-break" here. If LAN hosted, this works
    // just fine since `A3USPCM_menu_fnc_timerSave` is called on the "server".
    if (!isNil QGVAR(Timers)) then {
        _saveData set[QGVAR(Timers), GVAR(Timers) apply {
            if (_x isEqualType false) then {
                _x;
            } else {
                ASSUME_VARIABLE_TYPE(_x,createHashMap);
                private _data = +_x;
                _data set["handle", false];
                _data;
            };
        }];
    };
}] call CBA_fnc_addEventHandler;

nil;
