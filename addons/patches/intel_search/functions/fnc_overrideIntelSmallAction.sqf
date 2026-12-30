#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_patches_intel_search_fnc_overrideIntelSmallAction

Description:
    Add overridden "search intel" action on downed squad leaders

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
TRACE_1(QFUNC(overrideIntelSmallAction),_this);

if !assert(params[
    ["_unit", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _unit) exitWith {};

_unit addAction[
    format["<img image='\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa' size='1.6' shadow=2 /> <t>%1</t>", localize "STR_search_intel_text"],
    LINKFUNC(searchIntelOnLeader),
    nil, 4, true, false, "",
    QUOTE(isPlayer _this && !(_this getVariable[ARR_2(QQGVAR(searchingIntel),false)]) && !(_target getVariable[ARR_2(QQGVAR(intelFound),false)]) && { !([_target] call A3A_fnc_canFight) }),
    4
];

nil;
