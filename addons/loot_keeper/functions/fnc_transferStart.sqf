#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_transferStart

Description:
    Start transferring items from some container to loot keeper box

Parameters:
    0: _box - Loot keeper box object <OBJECT>
    1: _player - Player initializing the transfer <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(transferStart),_this);

if !assert(params[
    ["_box", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _box) exitWith {};
if !assert(!isNull _player) exitWith {};

// Use JNA "Select vehicle to open arsenal for" method until we create our own
[LLSTRING(TransferAction_DisplayName), LLSTRING(TransferAction_HintMessage)] call A3A_fnc_customHint;

[{
    TRACE_1(QFUNC(startTransfer),_this);
    params["_box"];

    if (_box isEqualTo (_box getVariable QGVAR(transferTarget))) exitWith {
        playSound "A3AP_UiFailure";
        _box setVariable[QGVAR(transferTarget), nil];
    };

    [_box getVariable QGVAR(transferTarget), _box] call FUNCMAIN(utilContainerCargoCopy);
    _box setVariable[QGVAR(transferTarget), nil];
    playSound3D["x\A3A\addons\core\Sounds\Misc\LootSuccess.ogg", _box];
}, {alive player},{
    params ["_object"];

    private _target = [cursorTarget, cursorObject] select isNull cursorTarget;
    _object setVariable[QGVAR(transferTarget), _target];

    !isNull _target && _object distance _target < 10 &&
    { [_target] call FUNCMAIN(utilVehicleHasCargo) };
}, _box] call jn_fnc_common_addActionSelect;

nil;
