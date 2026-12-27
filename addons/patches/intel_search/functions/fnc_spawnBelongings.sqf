#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_patches_intel_search_fnc_spawnBelongings

Description:
    Spawn belongings for a unit

Parameters:
    0: _unit - Unit to spawn belongings for <OBJECT>
    1: _player - Player performing the action <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(spawnBelongings),_this);

if !assert(canSuspend) exitWith {};
if !assert(params[
    ["_unit", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _unit) exitWith {};
if !assert(!isNull _player) exitWith {};

while { _player getVariable[QGVAR(searchingIntel), false] } do {
    private _belongings = _unit getVariable[QGVAR(belongings), []];
    private _belongingsCount = round random[1,2,8];

    if (count _belongings < _belongingsCount) then {
        private _position = [getPos _unit, 0.7, random 360] call SCRT_fnc_misc_extendPosition;

        if (_unit call SCRT_fnc_misc_isInHouse) then {
            private _height = getPosATL _unit select 2;
            _position = [_position select 0, _position select 1, _height];
        };

        private _belonging = [selectRandom belongings, _position, random 360] call SCRT_fnc_misc_createBelonging;

        _belongings pushBack _belonging; 
        _unit setVariable[QGVAR(belongings), _belongings];
    };

    uiSleep random 2.5;
};

nil;
