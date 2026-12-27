#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_patches_intel_search_fnc_searchIntelOnLeader

Description:
    Provide a better way of intel searching on downed squad leaders

Parameters:
    0: _unit - Downed unit <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(searchIntelOnLeader),_this);

if !assert(params[
    ["_unit", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _unit) exitWith {};

private _waitTime = _unit getVariable[QGVAR(intelWaitTime), round(5 + random 10)];
_unit setVariable[QGVAR(intelWaitTime), _waitTime];

[_unit] spawn FUNC(cleanUpBelongings);
[_unit, player] spawn FUNC(spawnBelongings);

player setVariable[QGVAR(searchedSquadLeader), _unit];
player setVariable[QGVAR(searchingIntel), true];
player playMoveNow selectRandom["AinvPknlMstpSnonWnonDnon_medic_1","AinvPknlMstpSnonWnonDnon_medic0","AinvPknlMstpSnonWnonDnon_medic1","AinvPknlMstpSnonWnonDnon_medic2"];
player setVariable[QGVAR(animDoneEH), player addEventHandler["AnimDone", {
    params["_player", "_anim"];

    TRACE_1("AnimDone",_this);

    if !(_player getVariable[QGVAR(searchingIntel), false]) then {
        LOG_1("Stopping animations for %1",_player);
        _player removeEventHandler[_thisEvent, _thisEventHandler];
    } else {
        LOG_1("Repeating animations for %1",_player);
        _player playMoveNow selectRandom["AinvPknlMstpSnonWnonDnon_medic_1","AinvPknlMstpSnonWnonDnon_medic0","AinvPknlMstpSnonWnonDnon_medic1","AinvPknlMstpSnonWnonDnon_medic2"];
    };
}]];

[
    LLSTRING(SearchingIntel_Text),
    _waitTime,
    { true },
    LINKFUNC(onSearchIntelComplete),
    LINKFUNC(onSearchIntelComplete),
    [player, _unit]
] call CBA_fnc_progressBar;

nil;
