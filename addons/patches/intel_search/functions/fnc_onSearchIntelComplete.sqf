#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_patches_intel_search_fnc_onSearchIntelComplete

Description:
    Handler called when CBA progress bar completed

Parameters:
    0: _parameters - Parameters handed to progress bar function <ANY>
    1: _success - Whether the progress bar completed successfully <BOOL>
    2: _elapsedTime - Time elapsed before progress bar was aborted <NUMBER>
    3: _totalTime - Total time set for the progress bar <NUMBER>
    4: _failureCode - Failure code indicating reason for progress bar abortion <NUMBER>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onSearchIntelComplete),_this);

if !assert(params[
    ["_parameters", nil, [[]]],
    ["_success", nil, [false]],
    ["_elapsedTime", nil, [0]],
    ["_totalTime", nil, [0]],
    ["_failureCode", nil, [0]]
]) exitWith {};

if !assert(_parameters params[
    ["_player", nil, [objNull]],
    ["_squadLeader", nil, [objNull]]
]) exitWith {};

if !assert(!isNull _player) exitWith {};
if !assert(!isNull _squadLeader) exitWith {};

// Cancelled. Immediately and unimmersively stop animation. If there are sudden
// enemies around, we don't want to wait for the animation to finish.
if !(_success) then {
    _player switchMove "";
};

// Reset animation handler
_player removeEventHandler["AnimDone", _player getVariable QGVAR(animDoneEH)];
_player setVariable[QGVAR(animDoneEH), nil];
_player setVariable[QGVAR(searchedSquadLeader), nil];
_player setVariable[QGVAR(searchingIntel), nil];

// Exit if aborted
if !(_success) exitWith {
    [localize "STR_intel_search_intel_header", localize "STR_cancel_search_tooltip"] call A3A_fnc_customHint;
};

// Do intel processing
private _hasIntel = _squadLeader getVariable["hasIntel", false];

_squadLeader setVariable[QGVAR(intelFound), true];
_squadLeader setVariable[QGVAR(intelWaitTime), nil];

if !(_hasIntel) then {
    [] call A3A_fnc_showNoIntelMessage;
} else {
    private _side = _squadLeader getVariable["side", sideUnknown];

    [localize "STR_intel_search_intel_header", localize "STR_intel_search_success_description"] call A3A_fnc_customHint;

    [5, _player] call A3A_fnc_addScorePlayer;
    [50, _player] call A3A_fnc_addMoneyPlayer;

    ["Small", _side] remoteExec["A3A_fnc_selectIntel", 2];
};

nil;
