#include "script_component.hpp"

#include "\x\A3A\addons\core\Includes\script_macros_defines.hpp"
#include "\x\A3A\addons\core\Includes\cba_events.hpp"

[
    ELSTRING(main,Title),
    QGVAR(InstantHeal),
    [LSTRING(Hotkeys_InstantHealSelf), LSTRING(Hotkeys_InstantHealSelfTooltip)],
    {},
    { [] call FUNCMAIN(healPlayer) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QGVAR(InstantHealGroup),
    [LSTRING(Hotkeys_InstantHealGroup), LSTRING(Hotkeys_InstantHealGroupTooltip)],
    {},
    { [] call FUNCMAIN(healGroup) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QGVAR(EmergencyInvincibility),
    [LSTRING(Hotkeys_EmergencyInvincibility), LSTRING(Hotkeys_EmergencyInvincibilityTooltip)],
    {},
    { [] call FUNCMAIN(emergencyInvincibility) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QGVAR(FireSmokeLauncher),
    [LSTRING(Hotkeys_FireSmokeLauncher), LSTRING(Hotkeys_FireSmokeLauncherTooltip)],
    {},
    { [] call FUNCMAIN(fireSmokeLauncher) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QEGVAR(weapons,ToggleSuppressors),
    [ELSTRING(weapons,Hotkeys_ToggleSuppressors), ELSTRING(weapons,Hotkeys_ToggleSuppressorsTooltip)],
    {},
    { [player] spawn EFUNC(weapons,toggleSuppressors) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QEGVAR(misc,RevealFOV),
    [ELSTRING(misc,Hotkeys_RevealFOV), ELSTRING(misc,Hotkeys_RevealFOVTooltip)],
    {},
    { [player] call EFUNC(misc,revealFOV) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QEGVAR(misc,WakeupUnconscious),
    [ELSTRING(misc,Hotkeys_WakeupUnconscious), ELSTRING(misc,Hotkeys_WakeupUnconsciousTooltip)],
    {},
    { [player] call EFUNC(misc,wakeupUnconscious) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QEGVAR(aafc,HotkeysToggleROEAll),
    [ELSTRING(aafc,HotkeysToggleROEAll), ELSTRING(aafc,HotkeysToggleROEAllTooltip)],
    {},
    { call EFUNC(aafc,toggleROEAll) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QEGVAR(aafc,HotkeysToggleUI),
    [ELSTRING(aafc,HotkeysToggleUI), ELSTRING(aafc,HotkeysToggleUITooltip)],
    {},
    { while { dialog } do { closeDialog 0 }; createDialog QEGVAR(aafc,ConfigTablet) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QEGVAR(vehicles,HotkeysSwitchSeat),
    [ELSTRING(vehicles,HotkeysSwitchSeat), ELSTRING(vehicles,HotkeysSwitchSeatTooltip)],
    {},
    { [] call EFUNC(vehicles,switchSeat) }
] call CBA_fnc_addKeybind;

[
    ELSTRING(main,Title),
    QEGVAR(vehicles,HotkeysMeepMeep),
    [ELSTRING(vehicles,HotkeysMeepMeep), ELSTRING(vehicles,HotkeysMeepMeepTooltip)],
    {},
    {
        !(isNull objectParent player) &&
        {[objectParent player, player] call EFUNC(vehicles,meepMeepCanDoAction)} &&
        {[objectParent player, player] call EFUNC(vehicles,meepMeepDoAction)}
    }
] call CBA_fnc_addKeybind;

GVAR(DiaryActions) = createHashMap;
GVAR(IntelCleanup) = false;
GVAR(IntelMarkers) = createHashMap;
GVAR(Timers) = [false, false];

[{
    allCurators apply {
        _x addCuratorEditableObjects[[player], false];
    };

    [] call FUNC(diaryInitialize);
    [] call FUNC(commanderMenuAppend);

    if (!isNil QGVAR(AdditionalBuildables) && { GVAR(AdditionalBuildables) isEqualType [] }) then {
        LOG("Applying additional buildables from server");
        GVAR(AdditionalBuildables) apply {
            TRACE_1(QFUNC(loadAdditionalBuildables),_x);
            A3A_buildableObjects pushBackUnique _x;
        };
    };

    if (!isNil QGVAR(AdditionalStatics) && { GVAR(AdditionalStatics) isEqualType [] }) then {
        LOG("Applying additional statics from server");
        GVAR(AdditionalStatics) apply {
            _x params["_class","_price"];
            TRACE_1(QFUNC(loadAdditionalStatics),_x);

            A3A_faction_reb get "staticMGs" pushBackUnique _class;
            A3U_blackMarketStock getOrDefault["STATICMG", createHashMap, true] set[_class, _price, true];
        };
    };

    if (!isNil QGVAR(AdditionalVehicles) && { GVAR(AdditionalVehicles) isEqualType [] }) then {
        LOG("Applying additional vehicles from server");

        private _typeMap = createHashMapFromArray[
            ["vehiclesLightArmed", "TANK"],
            ["vehiclesCivCar", "UNARMEDCAR"],
            ["vehiclesCivHeli", "HELI"],
            ["vehiclesCivPlane", "PLANE"],
            ["vehiclesCivBoat", "BOAT"],
            ["vehiclesPlane", "PLANE"],
            ["vehiclesBoat", "BOAT"]
        ];

        GVAR(AdditionalVehicles) apply {
            _x params[["_className","",[""]],["_price",0,[0]],["_type","",[""]]];

            TRACE_3(QFUNC(loadAdditionalVehicles),_className,_price,_type);

            A3A_faction_reb get _type pushBackUnique _className;
            A3U_blackMarketStock getOrDefault[_typeMap get _type, createHashMap, true] set[_className, _price, true];
        };
    };

    private _uniforms = GVAR(additionalUndercoverClothesClassList) splitString "," apply { trim _x } select {
        !isNil {
            switch true do {
                case !(_x isKindOf["Uniform_Base", configFile >> "CfgWeapons"]): {
                    WARNING_2("%1: classname %2 is not a valid uniform class",QFUNC(loadAdditionalUndercoverClothes),str _x);
                };
                case (_x in (A3A_faction_civ get "uniforms")): {
                    WARNING_2("%1: classname %2 is already in the list of available undercover clothes",QFUNC(loadAdditionalUndercoverClothes),str _x);
                };
                default {
                    LOG_2("%1: adding %2 to list of available undercover clothes",QFUNC(loadAdditionalUndercoverClothes),str _x);
                    true;
                };
            };
        };
    };

    A3A_faction_civ get "uniforms" append _uniforms;
}] call FUNCMAIN(utilOnA3UClientInitDone);

[CBA_EVENT_CLIENT_PLAYER_LOAD, {
    if !assert(params[
        ["_saveData", nil, [createHashMap]]
    ]) exitWith {};

    LOG("Restoring timers...");

    GVAR(Timers) = _saveData get QGVAR(Timers);

    if isNil QGVAR(Timers) then {
        LOG("No saved timers found, initializing empty array");
        GVAR(Timers) = [false, false];
    } else {
        LOG("Loading saved timers");

        if (GVAR(Timers) isEqualType []) then {
            GVAR(Timers) = GVAR(Timers) apply {
                if (_x isEqualType []) then {
                    ASSUME_VARIABLE_TYPE(_x,[]);
                    createHashMapFromArray _x;
                } else {
                    _x;
                };
            };
        } else {
            WARNING("Invalid timers data type, initializing with empty array");
            TRACE_1("invalid value",GVAR(Timers));

            GVAR(Timers) = [false, false];
        };
    };

    TRACE_1("loaded",GVAR(Timers));

    GVAR(Timers) apply {
        if (_x isEqualType createHashMap) then {
            [_x] call FUNC(timerStart);
        };
    };
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_CLIENT_PLAYER_SAVE, {
    if !assert(params[
        ["_saveData", nil, [createHashMap]]
    ]) exitWith {};

    _saveData deleteAt QGVAR(Timers);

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
